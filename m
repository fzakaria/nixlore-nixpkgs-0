From: "remix7531" <remix7531@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocq-mcp: init at 0.3.1-unstable-2026-07-21; python3Packages.pytanque: init at 0.2.2
Date: Thu, 16 Jul 2026 20:35:30 +0000
Message-ID: <542647.rc3598741899@nixpkgs.nixlore.dev>
In-Reply-To: <542647.rc3598313368@nixpkgs.nixlore.dev>
References: <542647@nixpkgs.nixlore.dev> <542647.rc3598313368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542647#discussion_r3598741899
X-GitHub-Login: remix7531
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rocq-mcp/package.nix b/pkgs/by-name/ro/rocq-mcp/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  dependencies = with python3Packages; [
> +    fastmcp
> +    psutil
> +    pytanque
> +  ];
> +
> +  # Tests require a running pet-server (Petanque/coq-lsp).
> +  doCheck = false;

No longer disabled. pytestCheckHook runs the unit suite. the important coqc/pet tests self-skip when those binaries are absent.
