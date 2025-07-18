From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blowfish-tools: init at 1.10.0
Date: Fri, 18 Jul 2025 01:01:44 +0000
Message-ID: <426247.rc2214620647@nixpkgs.nixlore.dev>
In-Reply-To: <426247.patch.f5095e0707b9@nixpkgs.nixlore.dev>
References: <426247@nixpkgs.nixlore.dev> <426247.patch.f5095e0707b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426247#discussion_r2214620647
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blowfish-tools/package.nix b/pkgs/by-name/bl/blowfish-tools/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  dontNpmBuild = true;
> +
> +  npmDepsHash = "sha256-P6XHXR4QcVCRz5ju36OzCTNxXtW9RYxkfhbp7kJVfoY=";
> +
> +  meta = {
> +    description = "CLI to initialize and configure a Blowfish project";
> +    homepage = "https://blowfish.page";

```suggestion
    homepage = "https://blowfish.page";
    changelog = "https://github.com/nunocoracao/blowfish-tools/releases/tag/${finalAttrs.src.tag}";
```
