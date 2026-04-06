From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/telemt: init module
Date: Mon, 06 Apr 2026 16:39:08 +0000
Message-ID: <504272.rc3040500887@nixpkgs.nixlore.dev>
In-Reply-To: <504272.patch.7ce6cde54435@nixpkgs.nixlore.dev>
References: <504272@nixpkgs.nixlore.dev> <504272.patch.7ce6cde54435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504272#discussion_r3040500887
X-GitHub-Login: SuperSandro2000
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

```suggestion
      url = "https://github.com/telemt/telemt/blob/main/LICENSE";
      free = false;
```

https://tools.spdx.org/app/check_license/ does not know it, but I also did not check it if it is really unfree or free
