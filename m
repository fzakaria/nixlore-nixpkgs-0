From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra-gamecube-loader: init at 0-unstable
Date: Wed, 24 Jun 2026 23:52:59 +0000
Message-ID: <459082.rc3470998144@nixpkgs.nixlore.dev>
In-Reply-To: <459082.patch.561613275414@nixpkgs.nixlore.dev>
References: <459082@nixpkgs.nixlore.dev> <459082.patch.561613275414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459082#discussion_r3470998144
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/ghidra-gamecube-loader/default.nix b/pkgs/tools/security/ghidra/extensions/ghidra-gamecube-loader/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    pkg = finalAttrs.finalPackage;
> +    data = ./deps.json;
> +  };
> +
> +  meta = {
> +    description = "A Nintendo GameCube binary loader for Ghidra";
> +    homepage = "https://github.com/Cuyler36/Ghidra-GameCube-Loader";
> +    downloadPage = "https://github.com/Cuyler36/Ghidra-GameCube-Loader/releases/tag/${finalAttrs.version}";

would be nice to add changelog

```suggestion
    homepage = "https://github.com/Cuyler36/Ghidra-GameCube-Loader";
    downloadPage = "https://github.com/Cuyler36/Ghidra-GameCube-Loader/releases/tag/${finalAttrs.version}";
    changelog = "https://github.com/Cuyler36/Ghidra-GameCube-Loader/releases/tag/${finalAttrs.version}";
```
