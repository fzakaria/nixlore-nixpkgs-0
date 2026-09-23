From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Wed, 23 Sep 2026 18:33:33 +0000
Message-ID: <535319.rc4085930250@nixpkgs.nixlore.dev>
In-Reply-To: <535319.rc4085802824@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.rc4085802824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r4085930250
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -1557,8 +1557,8 @@
>    ./services/security/certmgr.nix
>    ./services/security/cfssl.nix
>    ./services/security/clamav.nix
> +  ./services/security/crowdsec

oh right, sorry. It got reverted to file when reverting the doc commit bf32dd037240f845233c45ab55114ff82dd75941, and my diff tool isn't saying so clearly. Sorry for the confusion
