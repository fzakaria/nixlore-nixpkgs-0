From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: make `nodejs_*` depend on `nodejs-slim_*`
Date: Wed, 28 Jan 2026 10:10:12 +0000
Message-ID: <481461.rc2735891064@nixpkgs.nixlore.dev>
In-Reply-To: <481461.patch.7459fe949f29@nixpkgs.nixlore.dev>
References: <481461@nixpkgs.nixlore.dev> <481461.patch.7459fe949f29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481461#discussion_r2735891064
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -270,6 +270,7 @@ let
>          "out"
>          "libv8"
>        ]
> +      ++ lib.optional enableNpm "npm"

Do we actually still need the `enableNpm` flag? We'll always build it, right?
