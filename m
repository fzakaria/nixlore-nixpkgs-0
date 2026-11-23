From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dsniff: mark as vulnerable
Date: Mon, 23 Nov 2026 21:21:11 +0000
Message-ID: <592247.rc4672187640@nixpkgs.nixlore.dev>
In-Reply-To: <592247.patch.be477794d91b@nixpkgs.nixlore.dev>
References: <592247@nixpkgs.nixlore.dev> <592247.patch.be477794d91b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592247#discussion_r4672187640
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dsniff/package.nix b/pkgs/by-name/ds/dsniff/package.nix
> @@ -140,5 +140,7 @@ stdenv.mkDerivation (finalAttrs: {
>      maintainers = [ lib.maintainers.symphorien ];
>      # bsd and solaris should work as well
>      platforms = lib.platforms.linux;
> +
> +    knownVulnerabilities = [ "CVE-2026-134753: Out of bound write" ];

minor nitpick, I believe it's `Out-of-bounds` (with hyphens, plural form) (see https://cwe.mitre.org/data/definitions/787.html)
