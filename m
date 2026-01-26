From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinnacle: init at 0.2.4
Date: Mon, 26 Jan 2026 20:41:02 +0000
Message-ID: <482695.rc2729175651@nixpkgs.nixlore.dev>
In-Reply-To: <482695@nixpkgs.nixlore.dev>
References: <482695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482695#discussion_r2729175651
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -618,14 +611,50 @@ in
> [...]
> -    externalDeps = [
> -      {
> -        name = "CRYPT";
> -        dep = libxcrypt;
> -      }
> -    ];
> -  });
> +  luaposix = final.callPackage (

this is not how it's done. Look at the doc/other examples/git history.
