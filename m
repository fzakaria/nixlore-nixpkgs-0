From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: add patch to make alvr work with steam bubblewrap
Date: Tue, 14 Apr 2026 11:35:09 +0000
Message-ID: <508409.rc3079121774@nixpkgs.nixlore.dev>
In-Reply-To: <508409.patch.68200e0a0c83@nixpkgs.nixlore.dev>
References: <508409@nixpkgs.nixlore.dev> <508409.patch.68200e0a0c83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508409#discussion_r3079121774
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alvr/package.nix b/pkgs/by-name/al/alvr/package.nix
> @@ -59,6 +60,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        ffmpeg = lib.getDev ffmpeg_7;
>        x264 = lib.getDev x264;
>      })
> +    (fetchpatch {
> +      url = "https://github.com/eyJhb/ALVR/commit/7eea6d6bc936c6b2996134e2e528a8fba9c1a3c7.patch";

Please use the commit actually merged into alvr.

```suggestion
      url = "https://github.com/alvr-org/ALVR/commit/12a238b9ac9d63438163ff82cbd689733558a1e4.patch";
```
