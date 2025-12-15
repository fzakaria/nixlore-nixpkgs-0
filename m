From: "dthelegend" <dthelegend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fira: correct references from 'bboxtype' to 'carrois'
Date: Mon, 15 Dec 2025 00:22:54 +0000
Message-ID: <470694.rc2617629353@nixpkgs.nixlore.dev>
In-Reply-To: <470694.rc2617574407@nixpkgs.nixlore.dev>
References: <470694@nixpkgs.nixlore.dev> <470694.rc2617574407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470694#discussion_r2617629353
X-GitHub-Login: dthelegend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fira-go/package.nix b/pkgs/by-name/fi/fira-go/package.nix
> @@ -24,7 +24,7 @@ stdenvNoCC.mkDerivation {
>    '';
>  
>    meta = {
> -    homepage = "https://bboxtype.com/typefaces/FiraGO";
> +    homepage = "https://carrois.com/typefaces/FiraGO";

Fixed this link. I also took the liberty to change fira-go's source to the carrois.com link.
