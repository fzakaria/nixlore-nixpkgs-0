From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.stringzilla: fix build on `aarch64-linux`
Date: Tue, 21 Oct 2025 08:05:38 +0000
Message-ID: <453903.rc2447145617@nixpkgs.nixlore.dev>
In-Reply-To: <453903.patch.de60b9827c49@nixpkgs.nixlore.dev>
References: <453903@nixpkgs.nixlore.dev> <453903.patch.de60b9827c49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453903#discussion_r2447145617
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stringzilla/default.nix b/pkgs/development/python-modules/stringzilla/default.nix
> @@ -1,6 +1,7 @@
>  {
>    buildPythonPackage,
>    fetchFromGitHub,
> +  fetchpatch2,

Nit: can remove this now.
