From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rgl: init at 0.17.0
Date: Tue, 16 Dec 2025 04:16:20 +0000
Message-ID: <469914.rc2621700154@nixpkgs.nixlore.dev>
In-Reply-To: <469914.rc2621666273@nixpkgs.nixlore.dev>
References: <469914@nixpkgs.nixlore.dev> <469914.rc2621666273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469914#discussion_r2621700154
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rg/rgl/package.nix b/pkgs/by-name/rg/rgl/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    description = "Add-on Compiler for the Bedrock Edition of Minecraft";
> +    homepage = "https://github.com/ink0rr/rgl";
> +    changelog = "https://github.com/ink0rr/rgl/releases/tag/v${version}";
> +    license = with lib.licenses; [
> +      unfree
> +      mit
> +    ];
> +    mainProgram = "rgl";

The rgl should have platform specific issues???? It should just work on all platforms no???

EDIT: I am going to mark this as resolved, because it seems it won't have issues on unsupported systems because buildRustPackage specifies any platform that works with rust targets in nixpkgs.
