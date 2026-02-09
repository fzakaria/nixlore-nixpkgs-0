From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abc-verifier, yosys, openroad: use external abc-verifier
Date: Mon, 09 Feb 2026 09:46:09 +0000
Message-ID: <487363.rc2781645007@nixpkgs.nixlore.dev>
In-Reply-To: <487363.patch.12d4df91bdfb@nixpkgs.nixlore.dev>
References: <487363@nixpkgs.nixlore.dev> <487363.patch.12d4df91bdfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487363#discussion_r2781645007
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
> @@ -80,6 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
>      bison
>      flex
>      pkg-config
> +    abc-verifier

Keep sorted.
