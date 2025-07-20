From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blowfish-tools: init at 1.10.0
Date: Sun, 20 Jul 2025 15:01:05 +0000
Message-ID: <426247.rc2217853888@nixpkgs.nixlore.dev>
In-Reply-To: <426247.patch.f5095e0707b9@nixpkgs.nixlore.dev>
References: <426247@nixpkgs.nixlore.dev> <426247.patch.f5095e0707b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426247#discussion_r2217853888
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blowfish-tools/package.nix b/pkgs/by-name/bl/blowfish-tools/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  dontNpmBuild = true;
> +
> +  npmDepsHash = "sha256-P6XHXR4QcVCRz5ju36OzCTNxXtW9RYxkfhbp7kJVfoY=";
> +
> +  meta = {
> +    description = "CLI to initialize and configure a Blowfish project";
> +    homepage = "https://blowfish.page";
> +    changelog = "https://github.com/nunocoracao/blowfish-tools/releases/tag/v${finalAttrs.src.tag}";

```suggestion
    changelog = "https://github.com/nunocoracao/blowfish-tools/releases/tag/${finalAttrs.src.tag}";
```
The tag already includes `v`
