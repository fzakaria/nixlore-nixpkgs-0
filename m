From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wgpu-py: 0.31.0 -> 0.31.1, python3Packages.rendercanvas: 2.5.2 -> 2.6.3
Date: Mon, 29 Jun 2026 22:06:45 +0000
Message-ID: <536378.rc3494972905@nixpkgs.nixlore.dev>
In-Reply-To: <536378.rc3489582601@nixpkgs.nixlore.dev>
References: <536378@nixpkgs.nixlore.dev> <536378.rc3489582601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536378#discussion_r3494972905
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wgpu-py/triangle.nix b/pkgs/development/python-modules/wgpu-py/triangle.nix
> @@ -0,0 +1,13 @@
> [...]
> +  python3,
> +  python3Packages,
> +  writeShellApplication,
> +}:
> +writeShellApplication {
> +  name = "wgpu-py-triangle";
> +  runtimeInputs = [
> +    (python3.withPackages (ps: [ ps.wgpu-py ] ++ ps.wgpu-py.optional-dependencies.glfw))

`python3` gets adjusted to python313 and python314 etc. so that is already taken care of.
