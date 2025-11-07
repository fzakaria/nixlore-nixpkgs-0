From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: support building with ffmpeg 8
Date: Fri, 07 Nov 2025 05:27:57 +0000
Message-ID: <456828.rc2501735331@nixpkgs.nixlore.dev>
In-Reply-To: <456828.patch.9a13b5860ae2@nixpkgs.nixlore.dev>
References: <456828@nixpkgs.nixlore.dev> <456828.patch.9a13b5860ae2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456828#discussion_r2501735331
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ml/mlt/package.nix b/pkgs/by-name/ml/mlt/package.nix
> @@ -6,7 +6,7 @@
>    cmake,
>    pkg-config,
>    which,
> -  ffmpeg_7,
> +  ffmpeg,

Would be inclined to keep the versioned dependency (ffmpeg_8 rather than ffmpeg)

```suggestion
  ffmpeg_8,
```
