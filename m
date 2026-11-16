From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moodle: mark with known Vulnerabilities
Date: Mon, 16 Nov 2026 10:10:07 +0000
Message-ID: <588608.rc4584390707@nixpkgs.nixlore.dev>
In-Reply-To: <588608.rc4583966240@nixpkgs.nixlore.dev>
References: <588608@nixpkgs.nixlore.dev> <588608.rc4583966240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588608#discussion_r4584390707
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moodle/package.nix b/pkgs/by-name/mo/moodle/package.nix
> @@ -148,5 +148,8 @@ stdenv.mkDerivation rec {
>      homepage = "https://moodle.org/";
>      maintainers = [ ];
>      platforms = lib.platforms.all;
> +    knownVulnerabilities = [
> +      "Moodle has no listed maintainer and updates are not applied in a reasonable timeframe."

The problem is that Moodle was consistently outdated for months and vulnerable to many serious CVEs. Moodle users with public-facing installs are just too big of a target. I was considering adopting it since I've used it a lot in the past, but ideally, it should have a maintainer who still actively uses it.
