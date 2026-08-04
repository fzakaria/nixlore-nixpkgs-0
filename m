From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iptvnator: init at 0.22.0
Date: Tue, 04 Aug 2026 21:45:58 +0000
Message-ID: <540929.rc3716406938@nixpkgs.nixlore.dev>
In-Reply-To: <540929.patch.e6f4ac0c31ba@nixpkgs.nixlore.dev>
References: <540929@nixpkgs.nixlore.dev> <540929.patch.e6f4ac0c31ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540929#discussion_r3716406938
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/iptvnator/package.nix b/pkgs/by-name/ip/iptvnator/package.nix
> @@ -0,0 +1,168 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "4gray";
> +    repo = "iptvnator";
> +    rev = "v${version}";
> +    hash = "sha256-LKLM9SQ7TJCmsH2cDN4GAkTbvMtEfsDA3y40i4dGqJs=";
> +  };
> +
> +  electron = electron_41;

Why use a `let in`? just write it straight downwards.
