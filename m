From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemon: 1.69 -> 1.0-unstable
Date: Sun, 11 Jan 2026 15:35:04 +0000
Message-ID: <477560.c3734827642@nixpkgs.nixlore.dev>
In-Reply-To: <477560@nixpkgs.nixlore.dev>
References: <477560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477560#issuecomment-3734827642
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the contribution.

the version can be seen via `-x Print the Lemon version number.` which runs `printf("Lemon version 1.0\n");`

```
[nix-shell:~/.cache/nixpkgs-review/pr-477560]$ lemon -x
Lemon version 1.0
```

so i suggest to make it `1.0`. not sure why is was changed here: https://github.com/NixOS/nixpkgs/commit/fe9c463622f45745cfb1532e17e203cf8dffb4b0
