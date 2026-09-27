From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocp: init at 3.5.0, ancient: init at 2.3.0
Date: Sun, 27 Sep 2026 15:48:38 +0000
Message-ID: <539709.rc4115964089@nixpkgs.nixlore.dev>
In-Reply-To: <539709.patch.43dc04bfad5e@nixpkgs.nixlore.dev>
References: <539709@nixpkgs.nixlore.dev> <539709.patch.43dc04bfad5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539709#discussion_r4115964089
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ancient/package.nix b/pkgs/by-name/an/ancient/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    longDescription = ''
> +      Collection of decompression routines for old formats
> +      popular in the Amiga, Atari, and some other systems from
> +      the 80's and 90's, as well as some that are currently
> +      used which were used in some specific way in these old systems.
> +    '';
> +    homepage = "https://github.com/temisu/ancient/";
> +    changelog = "https://github.com/temisu/ancient/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/temisu/ancient/releases/tag/${finalAttrs.src.tag}";
```
