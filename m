From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ratspeak: init at 1.0.25
Date: Thu, 30 Jul 2026 21:44:01 +0000
Message-ID: <547494.rc3686444765@nixpkgs.nixlore.dev>
In-Reply-To: <547494.patch.7490ec4ea4e2@nixpkgs.nixlore.dev>
References: <547494@nixpkgs.nixlore.dev> <547494.patch.7490ec4ea4e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547494#discussion_r3686444765
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ratspeak/package.nix b/pkgs/by-name/ra/ratspeak/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +}:
> +
> +let
> +  # Ratspeak resolves its protocol crates by relative path from sibling
> +  # checkouts (../rsReticulum and friends). Upstream does not tag the
> +  # siblings together with every app release, so each one is pinned to the
> +  # revision current at the v1.0.25 release date.
> +  rsReticulum = fetchFromGitHub {

Why repackaging something already in nixpkgs ?
