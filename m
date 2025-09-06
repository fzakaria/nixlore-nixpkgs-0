From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] colmap: 3.9.1 -> 3.12.5-unstable-openimageio, poselib: init at 2.0.5
Date: Sat, 06 Sep 2025 22:22:00 +0000
Message-ID: <438672.rc2328387671@nixpkgs.nixlore.dev>
In-Reply-To: <438672.patch.a667c6a86c07@nixpkgs.nixlore.dev>
References: <438672@nixpkgs.nixlore.dev> <438672.patch.a667c6a86c07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438672#discussion_r2328387671
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poselib/package.nix b/pkgs/by-name/po/poselib/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  buildInputs = [ eigen ];
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];
> +
> +  enableParallelBuilding = true;

Should be on by default already?
