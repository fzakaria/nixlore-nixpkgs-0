From: "Myzel394" <Myzel394@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deck-app: init at 1.4.5
Date: Sat, 09 May 2026 13:41:43 +0000
Message-ID: <505988.rc3213221462@nixpkgs.nixlore.dev>
In-Reply-To: <505988.rc3213147588@nixpkgs.nixlore.dev>
References: <505988@nixpkgs.nixlore.dev> <505988.rc3213147588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505988#discussion_r3213221462
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deck-app/package.nix b/pkgs/by-name/de/deck-app/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  fetchurl,
> +  undmg,
> +  nix-update-script,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "deck-app";
> +  version = "1.4.3";

I'd honestly prefer to wait till this PR gets merged (except for big updates / security updates from your side), and then update Deck to the latest version, because, unfortunately, sometimes nix PRs can take months till they get merged
