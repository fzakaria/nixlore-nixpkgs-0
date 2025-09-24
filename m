From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wgrib2: init at 3.7.0
Date: Wed, 24 Sep 2025 14:36:25 +0000
Message-ID: <445805.rc2376029506@nixpkgs.nixlore.dev>
In-Reply-To: <445805.patch.110ee522bd65@nixpkgs.nixlore.dev>
References: <445805@nixpkgs.nixlore.dev> <445805.patch.110ee522bd65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445805#discussion_r2376029506
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wgrib2/package.nix b/pkgs/by-name/wg/wgrib2/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "wgrib2";
> +  version = "3.7.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "NOAA-EMC";
> +    repo = "wgrib2";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-zr+aAtZ4VzFQxjTCJqWg/ZIp1p8r9mSzeS0VSB3u2TM=";

```suggestion
    hash = "sha256-zr+aAtZ4VzFQxjTCJqWg/ZIp1p8r9mSzeS0VSB3u2TM=";
```
