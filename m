From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: add ghidralib
Date: Sun, 18 Jan 2026 21:59:47 +0000
Message-ID: <481428.rc2702757665@nixpkgs.nixlore.dev>
In-Reply-To: <481428.rc2702753333@nixpkgs.nixlore.dev>
References: <481428@nixpkgs.nixlore.dev> <481428.rc2702753333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481428#discussion_r2702757665
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/ghidralib/default.nix b/pkgs/tools/security/ghidra/extensions/ghidralib/default.nix
> @@ -0,0 +1,25 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  buildGhidraScripts,
> +}:
> +buildGhidraScripts {
> +  pname = "GhidraLib";
> +  version = "unstable-2024-12-26";

fixed
