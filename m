From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquibase: disable analytics/telemetry which is on by default since `v4.30` (since NixOS 25.05)
Date: Sat, 02 Aug 2025 21:33:38 +0000
Message-ID: <426771.rc2249406652@nixpkgs.nixlore.dev>
In-Reply-To: <426771.patch.1db3660e6e69@nixpkgs.nixlore.dev>
References: <426771@nixpkgs.nixlore.dev> <426771.patch.1db3660e6e69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426771#discussion_r2249406652
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liquibase/package.nix b/pkgs/by-name/li/liquibase/package.nix
> @@ -65,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
>        cat > $out/bin/liquibase <<EOF
>        #!/usr/bin/env bash
>        # taken from the executable script in the source

Nit: Presuming that the analytics part is not "taken from the executable script in the source", could you put your change in front of that comment?
