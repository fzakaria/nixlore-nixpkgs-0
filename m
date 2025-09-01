From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libkkc: drop
Date: Mon, 01 Sep 2025 10:26:21 +0000
Message-ID: <437721.rc2313559168@nixpkgs.nixlore.dev>
In-Reply-To: <437721.rc2308229727@nixpkgs.nixlore.dev>
References: <437721@nixpkgs.nixlore.dev> <437721.rc2308229727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437721#discussion_r2313559168
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1165,6 +1165,7 @@ mapAliases {
>    ibniz = throw "ibniz has been removed because it fails to compile and the source url is dead"; # Added 2025-04-07
>    ib-tws = throw "ib-tws has been removed from nixpkgs as it was broken"; # Added 2024-07-15
>    ib-controller = throw "ib-controller has been removed from nixpkgs as it was broken"; # Added 2024-07-15
> +  ibus-engines.kkc = throw "ibus-engines.kkc has been removed as it depending on libkkc which was removed"; # added 2025-08-28

You will need to define the alias in whatever file defines the `ibus-engines` attrset.
