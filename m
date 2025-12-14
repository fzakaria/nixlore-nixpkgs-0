From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg: update most versions
Date: Sun, 14 Dec 2025 07:02:40 +0000
Message-ID: <470220.rc2616783899@nixpkgs.nixlore.dev>
In-Reply-To: <470220.patch.f1ec69e0ddbe@nixpkgs.nixlore.dev>
References: <470220@nixpkgs.nixlore.dev> <470220.patch.f1ec69e0ddbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470220#discussion_r2616783899
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -185,7 +185,7 @@
>    withRuntimeCPUDetection ? true, # Detect CPU capabilities at runtime (disable to compile natively)
>    withGrayscale ? withFullDeps, # Full grayscale support
>    withSwscaleAlpha ? buildSwscale, # Alpha channel support in swscale. You probably want this when buildSwscale.
> -  withHardcodedTables ? withHeadlessDeps, # Hardcode decode tables instead of runtime generation
> +  withHardcodedTables ? false, # Hardcode decode tables instead of runtime generation #Note: currently brocken on the latest ffmpeg versions

Shall we pull https://code.ffmpeg.org/FFmpeg/FFmpeg/commit/1d47ae65bf6df91246cbe25c997b25947f7a4d1d instead?
