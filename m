From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purefetch: init at 0.2.7
Date: Thu, 23 Jul 2026 22:40:06 +0000
Message-ID: <545037.rc3641833203@nixpkgs.nixlore.dev>
In-Reply-To: <545037.patch.5b86f73d01e9@nixpkgs.nixlore.dev>
References: <545037@nixpkgs.nixlore.dev> <545037.patch.5b86f73d01e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545037#discussion_r3641833203
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/purefetch/package.nix b/pkgs/by-name/pu/purefetch/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-Pp3WfRb9Nt95pbZfU5enqlERRafHOtk9fpvZwt77TYs=";
> +  };
> +
> +  cargoHash = "sha256-kvXQzP9JD6hkcTjrMJnM8v+MzLEzJD47kDrJkYKlsYU=";
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";

```suggestion
```
This is the first option tried by default.
