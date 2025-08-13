From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] tutanota-desktop: 277.250414.1 -> 299.250725.1
Date: Wed, 13 Aug 2025 20:04:02 +0000
Message-ID: <433103.rc2274506798@nixpkgs.nixlore.dev>
In-Reply-To: <433103.patch.544e965ac81c@nixpkgs.nixlore.dev>
References: <433103@nixpkgs.nixlore.dev> <433103.patch.544e965ac81c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433103#discussion_r2274506798
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tutanota-desktop/package.nix b/pkgs/by-name/tu/tutanota-desktop/package.nix
> @@ -7,11 +7,11 @@
>  
>  appimageTools.wrapType2 rec {
>    pname = "tutanota-desktop";
> -  version = "277.250414.1";

You resolved conflicts, because the version on release-25.05 was different.

But that also means you'll need to adjust the commit message and PR title. This PR is now updating `277.250414.1 -> 299.250725.1`.
