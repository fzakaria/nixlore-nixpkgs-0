From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tone3000: init at 0.0.12
Date: Mon, 19 Oct 2026 22:11:44 +0000
Message-ID: <571548.rc4319397555@nixpkgs.nixlore.dev>
In-Reply-To: <571548@nixpkgs.nixlore.dev>
References: <571548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571548#discussion_r4319397555
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tone3000-bin/package.nix b/pkgs/by-name/to/tone3000-bin/package.nix
> @@ -0,0 +1,242 @@
> [...]
> +      mkdir -p "$presetDir"
> +      cp --update=none "$packageDir/share/tone3000/factory-presets/"*.t3kpreset "$presetDir/"
> +      echo "Factory presets installed in $presetDir (existing files preserved). Restart TONE3000 to rescan."
> +    '';
> +  };
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "tone3000-bin";

```suggestion
  pname = "tone3000";
```
