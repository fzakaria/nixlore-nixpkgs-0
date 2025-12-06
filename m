From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apx: add update script
Date: Sat, 06 Dec 2025 04:01:21 +0000
Message-ID: <467851.rc2594491168@nixpkgs.nixlore.dev>
In-Reply-To: <467851.patch.8fe6ac148007@nixpkgs.nixlore.dev>
References: <467851@nixpkgs.nixlore.dev> <467851.patch.8fe6ac148007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467851#discussion_r2594491168
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apx/package.nix b/pkgs/by-name/ap/apx/package.nix
> @@ -94,6 +118,7 @@ buildGoModule rec {
>      maintainers = with lib.maintainers; [
>        dit7ya
>        chewblacka
> +      masrlinu

Please separate this to a different commit
