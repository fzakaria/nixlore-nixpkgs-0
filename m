From: "ryonakano" <ryonakano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon.elementary-monitor: 0.17.2 -> 8.0.0
Date: Sun, 12 Oct 2025 00:55:15 +0000
Message-ID: <450691.rc2423243816@nixpkgs.nixlore.dev>
In-Reply-To: <450691.patch.060af028c00e@nixpkgs.nixlore.dev>
References: <450691@nixpkgs.nixlore.dev> <450691.patch.060af028c00e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450691#discussion_r2423243816
X-GitHub-Login: ryonakano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reco/package.nix b/pkgs/by-name/re/reco/package.nix
> @@ -2,30 +2,42 @@
> [...]
>    pantheon,
>    gst_all_1,
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "reco";
> -  version = "5.0.2";
> +  version = "5.1.0";

@bobby285271 I've released 5.1.1 with the livechart-2 support just now so that you don't need to patch 5.1.0 😉

https://github.com/ryonakano/reco/releases/tag/5.1.1
