From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] keeper-commander: init at 18.1.12
Date: Thu, 10 Dec 2026 07:46:39 +0000
Message-ID: <599253.rc4869077641@nixpkgs.nixlore.dev>
In-Reply-To: <599253.patch.99e6003998b2@nixpkgs.nixlore.dev>
References: <599253@nixpkgs.nixlore.dev> <599253.patch.99e6003998b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599253#discussion_r4869077641
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210074639.uZt82aEJ4LYQoA1S4F52nzEKYwSyWO6iya_-ctrXDq0@z>

> diff --git a/pkgs/by-name/ke/keeper-commander/package.nix b/pkgs/by-name/ke/keeper-commander/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  };
> +
> +  build-system = with python3Packages; [
> +    setuptools
> +    setuptools-scm
> +  ];
> +
> +  pythonRelaxDeps = [ "protobuf" ];

In that case, you should either add a comment explaining why the dependency needs to be relaxed, or provide a patch file. You simply cannot relax dependencies without providing any explanation.
