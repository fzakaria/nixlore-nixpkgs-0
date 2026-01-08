From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbluray: move comment to meta.longDescription
Date: Thu, 08 Jan 2026 06:30:20 +0000
Message-ID: <477950.rc2671048674@nixpkgs.nixlore.dev>
In-Reply-To: <477950.patch.10a9d1b8ed40@nixpkgs.nixlore.dev>
References: <477950@nixpkgs.nixlore.dev> <477950.patch.10a9d1b8ed40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477950#discussion_r2671048674
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libbluray/package.nix b/pkgs/by-name/li/libbluray/package.nix
> @@ -63,18 +59,19 @@ stdenv.mkDerivation rec {
> [...]
> +      inherit libbluray-full;
> +    };
> +  };
> +
>    meta = {
>      homepage = "http://www.videolan.org/developers/libbluray.html";
>      description = "Library to access Blu-Ray disks for video playback";
> +    longDescription = "See <https://wiki.archlinux.org/title/Blu-ray> hot to use";

hot -> how?
