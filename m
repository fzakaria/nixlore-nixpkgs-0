From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starfox64recomp: init at 1.0.3
Date: Wed, 31 Dec 2025 21:01:30 +0000
Message-ID: <474000.rc2655885634@nixpkgs.nixlore.dev>
In-Reply-To: <474000.patch.08380305f1e4@nixpkgs.nixlore.dev>
References: <474000@nixpkgs.nixlore.dev> <474000.patch.08380305f1e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474000#discussion_r2655885634
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starfox64recomp/package.nix b/pkgs/by-name/st/starfox64recomp/package.nix
> @@ -0,0 +1,179 @@
> [...]
> +    })
> +  ];
> +
> +  preConfigure = ''
> +    ln -s ${baseRom} ./starfox64.us.rev1.z64
> +    cp ${n64recomp}/bin/* .
> +    ln -s ${sm64tools}/bin/mio0 .
> +    ln -s ${comptool} ${comptool.name}

```suggestion
    ln -s ${comptool} comptool.py
```
