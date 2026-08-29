From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fff-mcp: init at 0.10.5
Date: Sat, 29 Aug 2026 13:26:14 +0000
Message-ID: <557679.rc3886692570@nixpkgs.nixlore.dev>
In-Reply-To: <557679.patch.87c74c8c0914@nixpkgs.nixlore.dev>
References: <557679@nixpkgs.nixlore.dev> <557679.patch.87c74c8c0914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557679#discussion_r3886692570
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/fff-mcp/package.nix b/pkgs/by-name/ff/fff-mcp/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  version = "0.10.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "dmtrKovalenko";
> +    repo = "fff";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-STWQVXZCTlXteuojY2L8dN5Hy+gcUYqn/FqxV4YbieA=";
> +  };

CI says

       > - Attribute `pkgs.fff-mcp` is a new package with `__structuredAttrs` unset or set to `false`.
       >   Please enable `__structuredAttrs = true;` in pkgs/by-name/ff/fff-mcp/package.nix.
       >  (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166)
