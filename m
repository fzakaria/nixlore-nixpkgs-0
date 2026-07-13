From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmaware: init at 2.8.0
Date: Mon, 13 Jul 2026 17:55:33 +0000
Message-ID: <496568.rc3572951510@nixpkgs.nixlore.dev>
In-Reply-To: <496568.rc3570239398@nixpkgs.nixlore.dev>
References: <496568@nixpkgs.nixlore.dev> <496568.rc3570239398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496568#discussion_r3572951510
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vm/vmaware/package.nix b/pkgs/by-name/vm/vmaware/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  fetchFromGitHub,
> +  cmake,
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "vmaware";
> +  version = "2.6.0";

good point. done.
