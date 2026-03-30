From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scantree: init at 0.0.4
Date: Mon, 30 Mar 2026 21:32:14 +0000
Message-ID: <451157.rc3012304556@nixpkgs.nixlore.dev>
In-Reply-To: <451157.patch.0d966335015f@nixpkgs.nixlore.dev>
References: <451157@nixpkgs.nixlore.dev> <451157.patch.0d966335015f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451157#discussion_r3012304556
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scantree/default.nix b/pkgs/development/python-modules/scantree/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    versioneer
> +  ];
> +
> +  dependencies = [
> +    attrs
> +    pathspec
> +  ];
> +

We should run the tests https://github.com/andhus/scantree/tree/master/tests
