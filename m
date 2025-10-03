From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant-custom-components.meshcore_ha: init at 2.1.3
Date: Fri, 03 Oct 2025 18:56:38 +0000
Message-ID: <440915.rc2403036364@nixpkgs.nixlore.dev>
In-Reply-To: <440915.patch.5ba65480eecb@nixpkgs.nixlore.dev>
References: <440915@nixpkgs.nixlore.dev> <440915.patch.5ba65480eecb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440915#discussion_r2403036364
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meshcore-cli/package.nix b/pkgs/by-name/me/meshcore-cli/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  lib,
> +  python3Packages,
> +  fetchFromGitHub,
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "meshcore-cli";
> +  version = "0-unstable-2025-09-06";

This should be `1.1.0`.
