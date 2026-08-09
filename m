From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eilmeldung: init at 1.7.2
Date: Sun, 09 Aug 2026 11:32:25 +0000
Message-ID: <550571.rc3743632283@nixpkgs.nixlore.dev>
In-Reply-To: <550571.patch.d241d4632b68@nixpkgs.nixlore.dev>
References: <550571@nixpkgs.nixlore.dev> <550571.patch.d241d4632b68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550571#discussion_r3743632283
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eilmeldung/package.nix b/pkgs/by-name/ei/eilmeldung/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  libxml2,
> +  sqlite,
> +  glib,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "eilmeldung";
> +  version = "1.6.0";

Update to newest release.
At the time of this comment, it's 1.7.2
