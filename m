From: "nolith" <nolith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services/misc/soft-serve: service does not have permissions to execute hooks
Date: Sun, 09 Aug 2026 12:43:59 +0000
Message-ID: <498748.c5231582759@nixpkgs.nixlore.dev>
In-Reply-To: <498748@nixpkgs.nixlore.dev>
References: <498748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498748#issuecomment-5231582759
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That you very much @monr3d for the workaround 🙏 

> [@monr3d](https://github.com/monr3d) That change looks like a reasonable fix to me as long as it is interpolated to use `stateDir`. Do you want to open up a PR with it?

I'm not sure it is needed, that option is already "soft-serve" without any interpolation and using the proposed fix just works because the folder is symlinked.

```
❯ ls -l /var/lib | grep soft
lrwxrwxrwx 1 root     root     18 Aug  9 12:38 soft-serve -> private/soft-serve
```
