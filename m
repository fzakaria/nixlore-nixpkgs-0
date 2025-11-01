From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark failing packages as broken
Date: Sat, 01 Nov 2025 17:02:22 +0000
Message-ID: <451447.rc2483799219@nixpkgs.nixlore.dev>
In-Reply-To: <451447.r3407600910@nixpkgs.nixlore.dev>
References: <451447@nixpkgs.nixlore.dev> <451447.r3407600910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451447#discussion_r2483799219
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/default.nix b/pkgs/development/mobile/androidenv/default.nix
> @@ -32,6 +32,21 @@ lib.recurseIntoAttrs rec {
>    inherit (test-suite) passthru;
>  
>    meta = {
> +    # Marked broken 2025-11-01 because it has failed on Hydra for nearly a year.
> +    broken = true;
> +    # Marked broken 2025-11-01 because it has failed on Hydra for nearly a year.

Too many comments here ;)
