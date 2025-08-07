From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jol-cli: init at 0.17
Date: Thu, 07 Aug 2025 13:07:50 +0000
Message-ID: <430726.rc2260275398@nixpkgs.nixlore.dev>
In-Reply-To: <430726.rc2258131789@nixpkgs.nixlore.dev>
References: <430726@nixpkgs.nixlore.dev> <430726.rc2258131789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430726#discussion_r2260275398
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/jol-cli/package.nix b/pkgs/by-name/jo/jol-cli/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  makeWrapper,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "jol-cli";
> +  version = "0.17";
> +
> +  src = fetchurl {

We prefer source builds whenever possible. Those packages should eventually be migrated to a source build.
