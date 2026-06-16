From: "yet-another-npc" <yet-another-npc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Game/solvitaire
Date: Tue, 16 Jun 2026 13:28:24 +0000
Message-ID: <523730.rc3421096052@nixpkgs.nixlore.dev>
In-Reply-To: <523730.rc3381257959@nixpkgs.nixlore.dev>
References: <523730@nixpkgs.nixlore.dev> <523730.rc3381257959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523730#discussion_r3421096052
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/solvitaire/package.nix b/pkgs/by-name/so/solvitaire/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "solvitaire";
> +  version = "0-unstable-2022-05-19";
> +
> +  src = fetchurl {
> +    url = "https://git.gir.st/solVItaire.git/snapshot/1883ee0c67f3e5f7807f7a886333360e31f804be.tar.gz";
> +    hash = "sha256-jxLhkb2ouVQTy7G0YXcppPOBPWbu/4uvAo+NIvkFj+o=";
> +  };

done
