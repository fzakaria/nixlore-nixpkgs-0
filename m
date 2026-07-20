From: "treierxyz" <treierxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocp: init at 3.5.0, ancient: init at 2.3.0
Date: Mon, 20 Jul 2026 14:41:39 +0000
Message-ID: <539709.rc3615131468@nixpkgs.nixlore.dev>
In-Reply-To: <539709.rc3614233055@nixpkgs.nixlore.dev>
References: <539709@nixpkgs.nixlore.dev> <539709.rc3614233055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539709#discussion_r3615131468
X-GitHub-Login: treierxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocp/package.nix b/pkgs/by-name/oc/ocp/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    patchShebangs --build playsndh/psgplay-git/script/tos
> +  '';
> +
> +  meta = {
> +    description = "Text-based music file player";
> +    longDescription = ''
> +      Open Cubic Player plays and visualizes various tracked music formats (Amiga modules, S3M, IT), chiptunes and other formats related to the demoscene.
> +      Visual output can be done through nCurses, Linux console (VCSA + FrameBuffer) or SDL.

Done.
