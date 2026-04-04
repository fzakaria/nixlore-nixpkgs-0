From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installShellFiles: Add elvish support to installShellCompletion
Date: Sat, 04 Apr 2026 05:07:15 +0000
Message-ID: <440440.rc3035145344@nixpkgs.nixlore.dev>
In-Reply-To: <440440.rc2325306682@nixpkgs.nixlore.dev>
References: <440440@nixpkgs.nixlore.dev> <440440.rc2325306682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440440#discussion_r3035145344
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installShellFiles/setup-hook.sh b/pkgs/by-name/in/installShellFiles/setup-hook.sh
> @@ -248,6 +252,7 @@ installShellCompletion() {
>          local sharePath
>          case "$curShell" in
>          bash) sharePath=bash-completion/completions;;
> +        elvish) sharePath=elvish/completions;;

Any reason to not update this PR to use the path proposed upstream?
