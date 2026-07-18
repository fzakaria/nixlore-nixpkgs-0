From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] norgolith: 0.4.0 -> 1.3.1, norgolith-mcp: init at 1.1.0, norgolith-plugin-sdk: init at 1.1.1
Date: Sat, 18 Jul 2026 12:55:55 +0000
Message-ID: <543045.rc3608400613@nixpkgs.nixlore.dev>
In-Reply-To: <543045.patch.a34d4902af8b@nixpkgs.nixlore.dev>
References: <543045@nixpkgs.nixlore.dev> <543045.patch.a34d4902af8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543045#discussion_r3608400613
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/norgolith-plugin-sdk/package.nix b/pkgs/by-name/no/norgolith-plugin-sdk/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  cargoRoot = "sdk";
> +  buildAndTestSubdir = "sdk";
> +
> +  meta = {
> +    description = "SDK for building Norgolith plugins";
> +    homepage = "https://norgolith.amartin.beer";
> +    changelog = "https://github.com/norgolith/core/releases/tag/${finalAttrs.pname}-v${finalAttrs.version}";

same here
