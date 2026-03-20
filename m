From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livekit-libwebrtc: 125-unstable-2025-07-25 -> 137-unstable-2026-03-12, enable x11 and pipewire, zed-editor: 0.226.5 -> 0.228.0
Date: Fri, 20 Mar 2026 14:55:40 +0000
Message-ID: <478907.rc2966251221@nixpkgs.nixlore.dev>
In-Reply-To: <478907.patch.6a6b02f3c1bf@nixpkgs.nixlore.dev>
References: <478907@nixpkgs.nixlore.dev> <478907.patch.6a6b02f3c1bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478907#discussion_r2966251221
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/livekit-libwebrtc/package.nix b/pkgs/by-name/li/livekit-libwebrtc/package.nix
> @@ -29,6 +28,18 @@
>    libxslt,
>    minizip,
>    ffmpeg_6,

This should probably be bumped to ffmpeg 8, if compatible
