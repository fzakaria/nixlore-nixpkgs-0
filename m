From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limesuite: fix build with cmake 4
Date: Wed, 08 Oct 2025 18:25:12 +0000
Message-ID: <449680.rc2414686189@nixpkgs.nixlore.dev>
In-Reply-To: <449680.patch.734df2a998a1@nixpkgs.nixlore.dev>
References: <449680@nixpkgs.nixlore.dev> <449680.patch.734df2a998a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449680#discussion_r2414686189
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/limesuite/default.nix b/pkgs/applications/radio/limesuite/default.nix
> @@ -25,6 +26,13 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-f1cXrkVCIc1MqTvlCUBFqzHLhIVueybVxipNZRlF2gE=";
>    };
>  
> +  patches = [
> +    (fetchpatch2 {
> +      url = "https://github.com/myriadrf/LimeSuite/commit/4e5ad459d50c922267a008e5cecb3efdbff31f09.patch?full_index=1";

```suggestion
      url = "https://github.com/myriadrf/LimeSuite/commit/4e5ad459d50c922267a008e5cecb3efdbff31f09.patch";
```
