From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] music-assistant: 2.9.13 -> 2.10.3
Date: Thu, 10 Sep 2026 11:25:02 +0000
Message-ID: <547702.rc3978541370@nixpkgs.nixlore.dev>
In-Reply-To: <547702.rc3958566919@nixpkgs.nixlore.dev>
References: <547702@nixpkgs.nixlore.dev> <547702.rc3958566919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547702#discussion_r3978541370
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
> @@ -137,11 +134,11 @@ in
>        path =
>          with pkgs;
>          [
> +          finalPackage.ffmpeg

deployed and playing music still works fine
