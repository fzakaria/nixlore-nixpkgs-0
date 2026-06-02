From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] python3Packages.trsfile: init at 2.2.5
Date: Tue, 02 Jun 2026 10:38:45 +0000
Message-ID: <527071.rc3340528215@nixpkgs.nixlore.dev>
In-Reply-To: <527071.patch.a6bc7b93b08a@nixpkgs.nixlore.dev>
References: <527071@nixpkgs.nixlore.dev> <527071.patch.a6bc7b93b08a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527071#discussion_r3340528215
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trsfile/default.nix b/pkgs/development/python-modules/trsfile/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    "trsfile"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Python library for reading/writing .trs files used by Riscure Inspector";
> +    homepage = "https://github.com/Keysight/python-trsfile";
> +    license = licenses.bsd3;
> +    maintainers = [ ];

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

meta.maintainers must be set for new packages.
