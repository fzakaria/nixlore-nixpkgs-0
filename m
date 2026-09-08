From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] music-assistant: 2.9.13 -> 2.10.3
Date: Tue, 08 Sep 2026 13:47:38 +0000
Message-ID: <547702.rc3958566919@nixpkgs.nixlore.dev>
In-Reply-To: <547702.patch.7772bcff2610@nixpkgs.nixlore.dev>
References: <547702@nixpkgs.nixlore.dev> <547702.patch.7772bcff2610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547702#discussion_r3958566919
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
> @@ -137,11 +134,11 @@ in
>        path =
>          with pkgs;
>          [
> +          finalPackage.ffmpeg

Why?


```suggestion
```
