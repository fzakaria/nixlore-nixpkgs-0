From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gst_all_1.gst-plugins-bad: refactor mesonFlags and add support for additional plugins
Date: Tue, 15 Sep 2026 15:44:09 +0000
Message-ID: <551844.rc4017496766@nixpkgs.nixlore.dev>
In-Reply-To: <551844.patch.39b1037bd121@nixpkgs.nixlore.dev>
References: <551844@nixpkgs.nixlore.dev> <551844.patch.39b1037bd121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551844#discussion_r4017496766
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -420,19 +473,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      };
>  
>      updateScript = directoryListingUpdater { odd-unstable = true; };
>    };
>  
>    meta = {
>      description = "GStreamer Bad Plugins";
> -    mainProgram = "gst-transcoder-1.0";

Why remove this? It is the only binary, so it makes sense to declare it as `mainProgram` too imo.
