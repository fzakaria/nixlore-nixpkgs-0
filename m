From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moodle: mark with known Vulnerabilities
Date: Mon, 16 Nov 2026 10:10:58 +0000
Message-ID: <588608.rc4584398751@nixpkgs.nixlore.dev>
In-Reply-To: <588608.rc4583966240@nixpkgs.nixlore.dev>
References: <588608@nixpkgs.nixlore.dev> <588608.rc4583966240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588608#discussion_r4584398751
X-GitHub-Login: herbetom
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

Moodle is a leaf package with a large attack surface.

Just because we've only now got an security tracker issue doesn't mean there were no others problems: https://moodle.org/security/index.php

If updates sit around since April and there isn't really an huge outcry about it that is IMHO unacceptable for such a package.

We need an active maintainer for it. The alternative is to drop it. I choose to propose the less aggressive option for now.
