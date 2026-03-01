From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-nixos: 2.1.1 -> 2.2.0
Date: Sun, 01 Mar 2026 01:09:49 +0000
Message-ID: <486948.rc2868104393@nixpkgs.nixlore.dev>
In-Reply-To: <486948.patch.7f6ff75e9888@nixpkgs.nixlore.dev>
References: <486948@nixpkgs.nixlore.dev> <486948.patch.7f6ff75e9888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486948#discussion_r2868104393
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-nixos/package.nix b/pkgs/by-name/mc/mcp-nixos/package.nix
> @@ -29,6 +29,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      anthropic
>      pytestCheckHook
>      pytest-asyncio
> +    pytest-cov

Please use pytest-cov-stub to not slow down test execution.
