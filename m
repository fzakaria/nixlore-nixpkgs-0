From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocq-mcp: init at 0.3.1-unstable-2026-07-21; python3Packages.pytanque: init at 0.2.2
Date: Sat, 18 Jul 2026 14:47:00 +0000
Message-ID: <542647.rc3608560523@nixpkgs.nixlore.dev>
In-Reply-To: <542647.patch.32311e8bc806@nixpkgs.nixlore.dev>
References: <542647@nixpkgs.nixlore.dev> <542647.patch.32311e8bc806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542647#discussion_r3608560523
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rocq-mcp/package.nix b/pkgs/by-name/ro/rocq-mcp/package.nix
> @@ -0,0 +1,54 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchFromGitHub,
> +  coqPackages,
> +}:
> +

```suggestion

let
  # Test data for TestMiniF2FSample; the test reads it via MINIF2F_WORKSPACE.
  minif2f = fetchFromGitHub {
    owner = "LLM4Rocq";
    repo = "miniF2F-rocq";
    rev = "d9480b5e4711a4a8e8334dad3ef2e72c2ec0efdd";
    hash = "sha256-3wMOF7gJ/UgPjbnnwlG3ky0MSCbBEUEOc8qT4fl67JU=";
  };
in

```
