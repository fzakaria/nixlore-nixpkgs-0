From: "implr" <implr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltfs: init at 2.4.9.1-10524
Date: Tue, 16 Jun 2026 01:00:06 +0000
Message-ID: <509379.rc3417494692@nixpkgs.nixlore.dev>
In-Reply-To: <509379.rc3411402154@nixpkgs.nixlore.dev>
References: <509379@nixpkgs.nixlore.dev> <509379.rc3411402154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509379#discussion_r3417494692
X-GitHub-Login: implr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260616010006.LASUN4_7PFWdyZ6MtEEl-v2lMvYF6yrLKrnYccnxxBw@z>

> diff --git a/pkgs/by-name/lt/ltfs/package.nix b/pkgs/by-name/lt/ltfs/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    libxml2
> +    net-snmp
> +  ];
> +
> +  env.NIX_CFLAGS_COMPILE = "-Wno-declaration-after-statement";
> +  preConfigure = ''
> +    ./autogen.sh
> +  '';

Right. Moved some deps around as well, must've broken earlier while I was rebasing.
