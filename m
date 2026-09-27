From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocp: init at 3.5.0, ancient: init at 2.3.0
Date: Sun, 27 Sep 2026 15:49:34 +0000
Message-ID: <539709.rc4115966680@nixpkgs.nixlore.dev>
In-Reply-To: <539709.patch.c220c8709b9f@nixpkgs.nixlore.dev>
References: <539709@nixpkgs.nixlore.dev> <539709.patch.c220c8709b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539709#discussion_r4115966680
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocp/package.nix b/pkgs/by-name/oc/ocp/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +    longDescription = ''
> +      Open Cubic Player plays and visualizes various tracked
> +      music formats (Amiga modules, S3M, IT), chiptunes and other
> +      formats related to the demoscene. Visual output can be done through
> +      nCurses, Linux console (VCSA + FrameBuffer) or SDL.
> +    '';
> +    homepage = "https://github.com/mywave82/opencubicplayer";
> +    changelog = "https://github.com/mywave82/opencubicplayer/blob/v${finalAttrs.version}/Changelog";

```suggestion
    changelog = "https://github.com/mywave82/opencubicplayer/blob/${finalAttrs.src.tag}/Changelog";
```
