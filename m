From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcamera: 0.7.0 -> 0.7.2
Date: Sat, 04 Jul 2026 10:22:18 +0000
Message-ID: <530557.rc3522984697@nixpkgs.nixlore.dev>
In-Reply-To: <530557.patch.038675afe21c@nixpkgs.nixlore.dev>
References: <530557@nixpkgs.nixlore.dev> <530557.patch.038675afe21c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530557#discussion_r3522984697
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix
> @@ -18,21 +18,25 @@
> [...]
>    withTracing ? lib.meta.availableOn stdenv.hostPlatform lttng-ust,
>    lttng-ust, # withTracing
>    withQcam ? false,
> +  withSoftispGPU ? true, # software ISP GPU acceleration
>    qt6, # withQcam
> +  libjpeg, # withQcam
>    libtiff, # withQcam
> +  SDL2, # withQcam

```suggestion
   # withQcam
  qt6,
  libjpeg,
  libtiff,
  SDL2,
```
