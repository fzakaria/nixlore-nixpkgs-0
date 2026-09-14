From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ofxclient: drop
Date: Mon, 14 Sep 2026 21:10:47 +0000
Message-ID: <436948.rc4009626539@nixpkgs.nixlore.dev>
In-Reply-To: <436948.patch.178fd5d55ff8@nixpkgs.nixlore.dev>
References: <436948@nixpkgs.nixlore.dev> <436948.patch.178fd5d55ff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436948#discussion_r4009626539
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1885,6 +1886,7 @@ mapAliases {
>    obliv-c = throw "obliv-c has been removed from Nixpkgs, as it has been unmaintained upstream for 4 years and does not build with supported GCC versions"; # Added 2025-08-18
>    ocis = throw "'ocis' has been removed because the package was lagging three major versions behind upstream"; # added 2026-08-02
>    oclgrind = throw "oclgrind has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-10
> +  ofxclient = throw "ofxclient has been removed as upstream has been unmaintained for 6 years"; # Added 2025-08-26

Wait, i am blind. This is a python package, this needs to go to `pkgs/top-level/python-aliases.nix`, sry. Missed that earlier, only saw this was inserted in the wrong place, but turns out it is the wrong file entirely.
