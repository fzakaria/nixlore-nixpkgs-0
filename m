From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Sun, 15 Jun 2025 18:13:50 +0000
Message-ID: <331833.rc2148673279@nixpkgs.nixlore.dev>
In-Reply-To: <331833.patch.22443ed99e86@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.patch.22443ed99e86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r2148673279
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vapoursynth-zip/package.nix b/pkgs/by-name/va/vapoursynth-zip/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    repo = "vapoursynth-zip";
> +    tag = "R${finalAttrs.version}";
> +    hash = "sha256-/bHD+t5upQ+So1k+5/IbNTfeugMqcnlDlaH/H9nXgR8=";
> +  };
> +
> +  nativeBuildInputs = [
> +    zig.hook
> +  ];

```suggestion
  buildInputs = [
    zig.hook
  ];
```
Required for `strictDeps = true` support (#178468)
