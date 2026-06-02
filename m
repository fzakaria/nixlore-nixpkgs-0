From: "MachXNU" <MachXNU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] python3Packages.trsfile: init at 2.2.5
Date: Tue, 02 Jun 2026 10:59:10 +0000
Message-ID: <527071.rc3340654565@nixpkgs.nixlore.dev>
In-Reply-To: <527071.rc3340528215@nixpkgs.nixlore.dev>
References: <527071@nixpkgs.nixlore.dev> <527071.rc3340528215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527071#discussion_r3340654565
X-GitHub-Login: MachXNU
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

ok, done
