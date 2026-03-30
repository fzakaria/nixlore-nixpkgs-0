From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miasma: init at 0.4.3
Date: Mon, 30 Mar 2026 10:41:36 +0000
Message-ID: <504917.rc3008978615@nixpkgs.nixlore.dev>
In-Reply-To: <504917.patch.71957011e373@nixpkgs.nixlore.dev>
References: <504917@nixpkgs.nixlore.dev> <504917.patch.71957011e373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504917#discussion_r3008978615
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miasma/package.nix b/pkgs/by-name/mi/miasma/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      for the slop machines.
> +
> +      Miasma is very fast and has a minimal memory footprint - you
> +      should not have to waste compute resources fending off the
> +      internet's leeches.
> +    '';
> +    homepage = "https://github.com/austin-weeks/miasma";
> +    license = lib.licenses.gpl3Plus;

```suggestion
    changelog = "https://github.com/austin-weeks/miasma/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.gpl3Plus;
```
