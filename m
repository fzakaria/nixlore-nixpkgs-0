From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordlicht: init at 0.4.5
Date: Wed, 08 Oct 2025 17:58:41 +0000
Message-ID: <448121.rc2414624425@nixpkgs.nixlore.dev>
In-Reply-To: <448121.patch.ed83cc4006ce@nixpkgs.nixlore.dev>
References: <448121@nixpkgs.nixlore.dev> <448121.patch.ed83cc4006ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448121#discussion_r2414624425
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordlicht/package.nix b/pkgs/by-name/no/nordlicht/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  buildInputs = [
> +    ffmpeg_4
> +    popt
> +  ];
> +
> +  cmakeFlags = [
> +    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"

use lib.cmakeFeature
