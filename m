From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ofxclient: drop
Date: Mon, 14 Sep 2026 15:12:27 +0000
Message-ID: <436948.rc4006622605@nixpkgs.nixlore.dev>
In-Reply-To: <436948.patch.178fd5d55ff8@nixpkgs.nixlore.dev>
References: <436948@nixpkgs.nixlore.dev> <436948.patch.178fd5d55ff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436948#discussion_r4006622605
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1886,6 +1887,7 @@ mapAliases {
>    ocis = throw "'ocis' has been removed because the package was lagging three major versions behind upstream"; # added 2026-08-02
>    oclgrind = throw "oclgrind has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-10
>    oguri = throw "'oguri' has been removed from nixpkgs because the upstream repository was archived. Please see https://github.com/vilhalmer/oguri#notice-unmaintained for upstream's suggested replacements."; # Added 2026-05-04
> +  ofxclient = throw "ofxclient has been removed as upstream has been unmaintained for 6 years"; # Added 2025-08-26

not alphabetically inserted, needs to be above oguri
