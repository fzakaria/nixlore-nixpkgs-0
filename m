From: "singhc7" <singhc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dos2unix: 7.5.5 -> 7.5.6
Date: Mon, 08 Jun 2026 21:11:59 +0000
Message-ID: <528086.rc3376395150@nixpkgs.nixlore.dev>
In-Reply-To: <528086.patch.22d2f863b58d@nixpkgs.nixlore.dev>
References: <528086@nixpkgs.nixlore.dev> <528086.patch.22d2f863b58d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528086#discussion_r3376395150
X-GitHub-Login: singhc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dos2unix/package.nix b/pkgs/by-name/do/dos2unix/package.nix
> @@ -15,18 +15,30 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-dfaSuEhMjCRXmi/9h98WuclCjtlUl+M5OiHRugaXrDM=";

Upstream just released version 7.5.6. It makes sense to roll the version bump into this PR rather than doing it separately, since you're already touching the file.
