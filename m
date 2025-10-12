From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cruise: init at 1.1.0
Date: Sun, 12 Oct 2025 07:07:42 +0000
Message-ID: <449342.rc2423373360@nixpkgs.nixlore.dev>
In-Reply-To: <449342.patch.5aabe8117721@nixpkgs.nixlore.dev>
References: <449342@nixpkgs.nixlore.dev> <449342.patch.5aabe8117721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449342#discussion_r2423373360
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cruise/package.nix b/pkgs/by-name/cr/cruise/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "NucleoFusion";
> +    repo = "cruise";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-0xIugbLlKlMODbMvsFzQXjKNNGY61tF4P/0loPlfs6o=";
> +  };
> +
> +  vendorHash = "sha256-Zx1rZl5ljlsBNV1eQKPtQ+SgJV9l5rS8hwBe8nX9dYQ=";
> +

```suggestion

  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = "--version";
  doInstallCheck = true;

```
if possible.
