From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove unused let bindings and @args
Date: Wed, 29 Apr 2026 21:53:35 +0000
Message-ID: <514611.rc3164394816@nixpkgs.nixlore.dev>
In-Reply-To: <514611.patch.aaf956a540a9@nixpkgs.nixlore.dev>
References: <514611@nixpkgs.nixlore.dev> <514611.patch.aaf956a540a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514611#discussion_r3164394816
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/suitesparse/default.nix b/pkgs/development/libraries/science/math/suitesparse/default.nix
> @@ -16,7 +16,6 @@
>  }@inputs:
>  
>  let
> -  stdenv = throw "Use effectiveStdenv instead";

Replace with assert?
