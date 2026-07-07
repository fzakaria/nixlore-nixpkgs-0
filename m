From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devsy, devsy-desktop: init at 1.16.2
Date: Tue, 07 Jul 2026 12:41:55 +0000
Message-ID: <539095.rc3536486296@nixpkgs.nixlore.dev>
In-Reply-To: <539095.patch.f01a14b283ec@nixpkgs.nixlore.dev>
References: <539095@nixpkgs.nixlore.dev> <539095.patch.f01a14b283ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539095#discussion_r3536486296
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devsy-desktop/package.nix b/pkgs/by-name/de/devsy-desktop/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +    repo = "devsy";
> +    tag = "v${version}";
> +    hash = "sha256-/2u3CC1RCSeHiEX7iQmrHwry36rGYzcdVcXynhl1G6k=";
> +  };
> +in
> +buildNpmPackage (finalAttrs: {
> +  pname = "devsy-desktop";
> +  inherit version src;

Nit: You can put `src/version` here instead of inside the `let ... in` block.
