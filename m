From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yggdrasil-ng: init at 0.1.4
Date: Sun, 12 Apr 2026 22:07:30 +0000
Message-ID: <508953.rc3070240770@nixpkgs.nixlore.dev>
In-Reply-To: <508953@nixpkgs.nixlore.dev>
References: <508953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508953#discussion_r3070240770
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yg/yggdrasil-ng/package.nix b/pkgs/by-name/yg/yggdrasil-ng/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "Revertron";
> +    repo = "Yggdrasil-ng";
> +    tag = "v${oldAttrs.version}";
> +    hash = "sha256-AutOV1FXBeiG9CNoVSili3sF+QndZI2L7b72jdPOe5E=";
> +  };
> +
> +  cargoHash = "sha256-9/whbfM5fMZT6COo2HvdCmeCFC93NI1GXhGNAAaTiLM=";
> +

```suggestion

  __structuredAttrs = true;

```
