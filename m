From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] colmap: 3.9.1 -> 3.12.5-unstable-openimageio, poselib: init at 2.0.5
Date: Fri, 03 Oct 2025 20:17:19 +0000
Message-ID: <438672.rc2403251088@nixpkgs.nixlore.dev>
In-Reply-To: <438672.rc2389114339@nixpkgs.nixlore.dev>
References: <438672@nixpkgs.nixlore.dev> <438672.rc2389114339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438672#discussion_r2403251088
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycolmap/default.nix b/pkgs/development/python-modules/pycolmap/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  perl,
> +}:
> +buildPythonPackage {
> +  pname = "pycolmap";
> +
> +  inherit (colmap) src version;
> +
> +  patches = colmap.patches ++ [ ./remove-version-bounds.patch ];

Done in newer force-push.
