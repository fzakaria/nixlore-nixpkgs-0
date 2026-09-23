From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcd: init at 1.19.1
Date: Wed, 23 Sep 2026 14:11:14 +0000
Message-ID: <566179.rc4083382325@nixpkgs.nixlore.dev>
In-Reply-To: <566179.patch.b59d2d85a52c@nixpkgs.nixlore.dev>
References: <566179@nixpkgs.nixlore.dev> <566179.patch.b59d2d85a52c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566179#discussion_r4083382325
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kcd/package.nix b/pkgs/by-name/kc/kcd/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-/bwpPWnSYN3VOeNGRYVKmKY/wHctwA23pI6eOhElSCI=";
> +  };
> +
> +  vendorHash = "sha256-/rT2aUVw0AG5oSMq/nTaybsvMUd+bPLMPJR2J1dltic=";
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${finalAttrs.version}"

if we're setting version, we can likely use `versionCheckHook`?
