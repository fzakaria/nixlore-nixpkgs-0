From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installShellFiles: Add elvish support to installShellCompletion
Date: Fri, 05 Sep 2025 14:46:52 +0000
Message-ID: <440440.rc2325306682@nixpkgs.nixlore.dev>
In-Reply-To: <440440.patch.4285dd1981b5@nixpkgs.nixlore.dev>
References: <440440@nixpkgs.nixlore.dev> <440440.patch.4285dd1981b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440440#discussion_r2325306682
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installShellFiles/setup-hook.sh b/pkgs/by-name/in/installShellFiles/setup-hook.sh
> @@ -248,6 +252,7 @@ installShellCompletion() {
>          local sharePath
>          case "$curShell" in
>          bash) sharePath=bash-completion/completions;;
> +        elvish) sharePath=elvish/completions;;

Urgh, misread elves/elvish#1564, the proposed path is `elvish/lib/completions`
