From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: 2.93rel2 -> 2.93
Date: Tue, 09 Jun 2026 21:04:14 +0000
Message-ID: <528905.rc3383837626@nixpkgs.nixlore.dev>
In-Reply-To: <528905.patch.145af3b0da9e@nixpkgs.nixlore.dev>
References: <528905@nixpkgs.nixlore.dev> <528905.patch.145af3b0da9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528905#discussion_r3383837626
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnsmasq/package.nix b/pkgs/by-name/dn/dnsmasq/package.nix
> @@ -122,6 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
>      platforms = with lib.platforms; linux ++ darwin;
>      maintainers = with lib.maintainers; [
>        fpletz
> +      yuannan

This should be done in a separate commit.
