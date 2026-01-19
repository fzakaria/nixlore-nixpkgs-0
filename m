From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: add ghidralib
Date: Mon, 19 Jan 2026 20:45:02 +0000
Message-ID: <481428.rc2706034027@nixpkgs.nixlore.dev>
In-Reply-To: <481428.rc2703026268@nixpkgs.nixlore.dev>
References: <481428@nixpkgs.nixlore.dev> <481428.rc2703026268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481428#discussion_r2706034027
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
> +  version = "unstable-2025-10-31";

fixed
