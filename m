From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvdpau-va-gl: pull upstream `cmake-4` fix
Date: Sat, 20 Sep 2025 16:41:54 +0000
Message-ID: <444579.rc2365708284@nixpkgs.nixlore.dev>
In-Reply-To: <444579.patch.ef3873099d53@nixpkgs.nixlore.dev>
References: <444579@nixpkgs.nixlore.dev> <444579.patch.ef3873099d53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444579#discussion_r2365708284
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvdpau-va-gl/package.nix b/pkgs/by-name/li/libvdpau-va-gl/package.nix
> @@ -26,6 +27,25 @@ stdenv.mkDerivation rec {
>      sha256 = "0asndybfv8xb0fx73sjjw5kydqrahqkm6n04lh589pbf18s5qlld";
>    };
>  
> +  patches = [
> +    # cmake-4 compatibility
> +    (fetchpatch {
> +      name = "cmake-4-1.patch";
> +      url = "https://github.com/i-rinat/libvdpau-va-gl/commit/30c8ac91f3aa2843f7dc1c1d167e09fad447fd91.patch";

```suggestion
      url = "https://github.com/i-rinat/libvdpau-va-gl/commit/30c8ac91f3aa2843f7dc1c1d167e09fad447fd91.patch?full_index=1";
```

I believe github commit fetches should get a `full_index` for reproducibility reasons.
