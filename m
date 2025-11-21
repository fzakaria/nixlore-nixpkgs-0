From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich: 2.2.3 -> 2.3.1
Date: Fri, 21 Nov 2025 17:29:57 +0000
Message-ID: <463349.rc2550492358@nixpkgs.nixlore.dev>
In-Reply-To: <463349.patch.936f1a6066df@nixpkgs.nixlore.dev>
References: <463349@nixpkgs.nixlore.dev> <463349.patch.936f1a6066df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463349#discussion_r2550492358
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extism-js/package.nix b/pkgs/by-name/ex/extism-js/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    changelog = "https://github.com/extism/js-pdk/releases/tag/${tag}";
> +    description = "Write Extism plugins in JavaScript & TypeScript";
> +    homepage = "https://github.com/extism/js-pdk";
> +    license = lib.licenses.bsd3;
> +    mainProgram = "extism-js";
> +    maintainers = [ lib.maintainers.dotlambda ];
> +    platforms = lib.attrNames hashes;
> +  };

```suggestion
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
```
