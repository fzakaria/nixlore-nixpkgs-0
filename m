From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knobkraft-orm: init at 2.7.1
Date: Sat, 25 Oct 2025 01:47:08 +0000
Message-ID: <454672.rc2462339800@nixpkgs.nixlore.dev>
In-Reply-To: <454672.patch.8a8374acb1f8@nixpkgs.nixlore.dev>
References: <454672@nixpkgs.nixlore.dev> <454672.patch.8a8374acb1f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454672#discussion_r2462339800
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kn/knobkraft-orm/package.nix b/pkgs/by-name/kn/knobkraft-orm/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    libwebp
> +  ];
> +
> +  # Issue has been raised and should be resolved with next release.
> +  # CMakeLists.txt needs three more lines to properly build.
> +  patches = [ ./temporary.patch ];
> +
> +  cmakeFlags = [

use lib.cmakeBool and lib.cmakeFeature
