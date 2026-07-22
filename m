From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wordfreq: 3.0.2 -> 3.2.0
Date: Wed, 22 Jul 2026 21:47:01 +0000
Message-ID: <542527.rc3634047854@nixpkgs.nixlore.dev>
In-Reply-To: <542527.patch.fd972d00a8e9@nixpkgs.nixlore.dev>
References: <542527@nixpkgs.nixlore.dev> <542527.patch.fd972d00a8e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542527#discussion_r3634047854
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wordfreq/default.nix b/pkgs/development/python-modules/wordfreq/default.nix
> @@ -14,21 +15,23 @@
>  
>  buildPythonPackage rec {

while we're nitpicking, can we make this package use finalAttrs instead of rec?
