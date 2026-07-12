From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Sun, 12 Jul 2026 12:42:03 +0000
Message-ID: <535285.rc3566315070@nixpkgs.nixlore.dev>
In-Reply-To: <535285.rc3562936025@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev> <535285.rc3562936025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#discussion_r3566315070
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esphome-device-builder/package.nix b/pkgs/by-name/es/esphome-device-builder/package.nix
> @@ -0,0 +1,190 @@
> [...]
> +    repo = "device-builder";
> +    tag = finalAttrs.version;
> +    hash = "sha256-3nBpi5tUxOBgz0w4jJ8bYf5R2n7IUBy/Z319Pnt+beM=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"'

Done.
