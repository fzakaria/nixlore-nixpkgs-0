From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jxscout: init at 0.9.4
Date: Sun, 15 Mar 2026 20:59:51 +0000
Message-ID: <490238.rc2937344596@nixpkgs.nixlore.dev>
In-Reply-To: <490238.patch.3690c3a96967@nixpkgs.nixlore.dev>
References: <490238@nixpkgs.nixlore.dev> <490238.patch.3690c3a96967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490238#discussion_r2937344596
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jx/jxscout/package.nix b/pkgs/by-name/jx/jxscout/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  vendorHash = null;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  buildInputs = [
> +    prettier
> +    bun

prettier and bun should go to nativeBuildInputs if used at build time. If we only wrap them we do not need them in either inputs at all.
