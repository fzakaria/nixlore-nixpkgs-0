From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] air-formatter: add shell completions
Date: Thu, 02 Jul 2026 07:23:59 +0000
Message-ID: <537602.c4863228222@nixpkgs.nixlore.dev>
In-Reply-To: <537602@nixpkgs.nixlore.dev>
References: <537602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537602#issuecomment-4863228222
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `nix-env -iA` gives a reliable result. But I did a hacky way

```console
$ export PATH=/nix/path/to/air-formatter/bin:$PATH
$ source /nix/path/to/ai-formatter/share/bash-completion/completions/air-formatter.bash
$ air (tab)
-h                         -V                         --log-level                --no-color                 --help                     --version                  format                     language-server            generate-shell-completion  help
```
