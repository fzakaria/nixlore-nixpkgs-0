From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prmt: 0.2.6 -> 0.6.0
Date: Tue, 16 Jun 2026 21:12:50 +0000
Message-ID: <532373.rc3424069123@nixpkgs.nixlore.dev>
In-Reply-To: <532373.patch.fb8babf2a3dd@nixpkgs.nixlore.dev>
References: <532373@nixpkgs.nixlore.dev> <532373.patch.fb8babf2a3dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532373#discussion_r3424069123
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prmt/package.nix b/pkgs/by-name/pr/prmt/package.nix
> @@ -7,34 +7,37 @@
>  }:
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "prmt";
> -  version = "0.2.6";
> +  version = "0.6.0";

```suggestion
  version = "0.6.0";
  __structuredAttrs = true;
```
