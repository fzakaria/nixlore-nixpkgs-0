From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: require GitHub handle (enforce via CI)
Date: Wed, 27 Aug 2025 15:38:30 +0000
Message-ID: <437085.rc2304392421@nixpkgs.nixlore.dev>
In-Reply-To: <437085.rc2304364462@nixpkgs.nixlore.dev>
References: <437085@nixpkgs.nixlore.dev> <437085.rc2304364462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437085#discussion_r2304392421
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/maintainer-module.nix b/lib/tests/maintainer-module.nix
> @@ -17,11 +17,9 @@ in
>      };
>      github = lib.mkOption {
>        type = types.nullOr types.str;

No, absolutely not, thanks for spotting that!
