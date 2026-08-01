From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb-mcp-server: init at 1.14.0
Date: Sat, 01 Aug 2026 12:01:54 +0000
Message-ID: <545338.rc3695564917@nixpkgs.nixlore.dev>
In-Reply-To: <545338.patch.7f09081b0036@nixpkgs.nixlore.dev>
References: <545338@nixpkgs.nixlore.dev> <545338.patch.7f09081b0036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545338#discussion_r3695564917
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mongodb-mcp-server/package.nix b/pkgs/by-name/mo/mongodb-mcp-server/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  pnpmDeps = fetchPnpmDeps {
> +    inherit (finalAttrs) pname version src;
> +    inherit pnpm;
> +    fetcherVersion = 4;
> +    hash = "sha256-svT6N2+fe3yDFPzV9ih1Iz6vdgXQSIb06dLZj2FKOH4=";
> +  };
> +
> +  # no binaries to strip; speed up build by ~1 minute by skipping

```suggestion
```
i think `dontStrip` is self explanatory
