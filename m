From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: fix build number and commit
Date: Fri, 06 Nov 2026 00:01:58 +0000
Message-ID: <583790.c6672800527@nixpkgs.nixlore.dev>
In-Reply-To: <583790@nixpkgs.nixlore.dev>
References: <583790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583790#issuecomment-6672800527
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@attilaolah I see. I've seen nix-update misbehaving before, it also doesn't retain our PR template. I would suggest to use our official maintainers script, like:

```
$ nix-shell maintainers/scripts/update.nix --argstr package llama-cpp
```

That should take care of picking the right update script for the package.
