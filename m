From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctv-viewer: 0.1.9-unstable-2025-06-13 -> 0.1.9-dev
Date: Sat, 21 Feb 2026 17:58:42 +0000
Message-ID: <435266.rc2836413572@nixpkgs.nixlore.dev>
In-Reply-To: <435266.patch.e5a680a91ead@nixpkgs.nixlore.dev>
References: <435266@nixpkgs.nixlore.dev> <435266.patch.e5a680a91ead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435266#discussion_r2836413572
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cctv-viewer/package.nix b/pkgs/by-name/cc/cctv-viewer/package.nix
> @@ -55,7 +55,7 @@ stdenv.mkDerivation {
>    '';
>  
>    meta = {
> -    description = "Viewer and mounter for video streams";
> +    description = "A simple Qt application for simultaneously viewing multiple video streams. Designed for high performance and low latency. Based on ffmpeg.";

Description must not start with an article and be a single sentence, see [here](https://github.com/NixOS/nixpkgs/blob/645eca143bdea409980d1d31e513abb96c55ba06/pkgs/README.md#meta-attributes). You can use `longDescription` if you want to write more. 

```suggestion
    description = "Simple Qt application for simultaneously viewing multiple video streams";
```
