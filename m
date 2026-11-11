From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean-engine: init at 0-unstable-2026-11-02
Date: Wed, 11 Nov 2026 23:07:46 +0000
Message-ID: <582928.rc4544224706@nixpkgs.nixlore.dev>
In-Reply-To: <582928.patch.57dc77f9674b@nixpkgs.nixlore.dev>
References: <582928@nixpkgs.nixlore.dev> <582928.patch.57dc77f9674b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582928#discussion_r4544224706
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lean-engine/package.nix b/pkgs/by-name/le/lean-engine/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  fetchFromGitHub,
> +  python312,
> +}:
> +
> +let
> +  # The engine's Python bridge imports pandas while building its converters, so
> +  # Python algorithms need an interpreter that has it. Python 3.12 is the
> +  # version pythonnet supports.

If not newer version is supported, then we cannot add this package.
