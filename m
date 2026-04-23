From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-mcp: init at 3.0.0-beta.10
Date: Thu, 23 Apr 2026 23:03:28 +0000
Message-ID: <491453.rc3134432247@nixpkgs.nixlore.dev>
In-Reply-To: <491453.patch.83419e790f38@nixpkgs.nixlore.dev>
References: <491453@nixpkgs.nixlore.dev> <491453.patch.83419e790f38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491453#discussion_r3134432247
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-mcp/package.nix b/pkgs/by-name/az/azure-mcp/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -d $out/bin $out/share/azure-mcp
> +
> +    # Install the binary and supporting files.

```suggestion
```
