From: "tincotema" <tincotema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{pytango,zapf,quango,pluto}: init
Date: Tue, 04 Aug 2026 16:26:01 +0000
Message-ID: <547650.rc3714344828@nixpkgs.nixlore.dev>
In-Reply-To: <547650.rc3703466272@nixpkgs.nixlore.dev>
References: <547650@nixpkgs.nixlore.dev> <547650.rc3703466272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547650#discussion_r3714344828
X-GitHub-Login: tincotema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytango/default.nix b/pkgs/development/python-modules/pytango/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +  dontUseCmakeConfigure = true;
> +
> +  build-system = [
> +    scikit-build-core
> +    pybind11
> +    numpy
> +    pybind11-stubgen

shoud be fixted now, the .pyi files now show up
