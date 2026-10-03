From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cec: init at 0.2.8, cecdaemon: init at 1.0.0-unstable-2025-11-12
Date: Sat, 03 Oct 2026 17:17:56 +0000
Message-ID: <464399.rc4174095382@nixpkgs.nixlore.dev>
In-Reply-To: <464399.patch.56897c02a6da@nixpkgs.nixlore.dev>
References: <464399@nixpkgs.nixlore.dev> <464399.patch.56897c02a6da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464399#discussion_r4174095382
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/cecdaemon/package.nix b/pkgs/by-name/ce/cecdaemon/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +      url = "https://github.com/simons-public/cecdaemon/commit/06c467827da0e50922be6de87440eee0540140ed.diff";
> +      hash = "sha256-knUZ9iNvkucEkOyvB14A4q5Ggv7KZkwmNMPc1lWt1Dw=";
> +    })
> +  ];
> +
> +  build-system = [
> +    python3.pkgs.setuptools
> +    python3.pkgs.wheel

```suggestion
```
