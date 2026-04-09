From: "C0BECTb" <C0BECTb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/telemt: init module
Date: Thu, 09 Apr 2026 16:38:37 +0000
Message-ID: <504272.rc3059324952@nixpkgs.nixlore.dev>
In-Reply-To: <504272.rc3040500887@nixpkgs.nixlore.dev>
References: <504272@nixpkgs.nixlore.dev> <504272.rc3040500887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504272#discussion_r3059324952
X-GitHub-Login: C0BECTb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/telemt/package.nix b/pkgs/by-name/te/telemt/package.nix
> @@ -20,6 +21,15 @@ rustPlatform.buildRustPackage rec {
>      mainProgram = "telemt";
>      description = "MTProxy for Telegram on Rust + Tokio";
>      homepage = "https://github.com/telemt/telemt";
> -    maintainers = with lib.maintainers; [ r4v3n6101 ];
> +    license = {
> +      shortName = "telemt-license";
> +      fullName = "TELEMT Public License 3";
> +      url = "https://github.com/telemt/telemt/blob/main/LICENSE";

I don't have the expertise to evaluate a license like that either, so I guess setting `free = false;` is the right call for now.
