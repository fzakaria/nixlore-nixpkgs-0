From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.granian: 2.7.9 -> 2.8.1, run tests kinda
Date: Mon, 03 Aug 2026 21:31:07 +0000
Message-ID: <548939.rc3707821765@nixpkgs.nixlore.dev>
In-Reply-To: <548939.patch.7805cd2dbbed@nixpkgs.nixlore.dev>
References: <548939@nixpkgs.nixlore.dev> <548939.patch.7805cd2dbbed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548939#discussion_r3707821765
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/granian/default.nix b/pkgs/development/python-modules/granian/default.nix
> @@ -95,6 +97,26 @@ buildPythonPackage rec {
>    # FIXME: root cause and fix this.
>    doCheck = false;
>  
> +  # run pytest in passthru.tests

that's what, not why.

do we need it with the context above?
