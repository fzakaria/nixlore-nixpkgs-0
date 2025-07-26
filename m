From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] logisim-ita: init at 2.16.2.0
Date: Sat, 26 Jul 2025 20:56:57 +0000
Message-ID: <428099.rc2233257661@nixpkgs.nixlore.dev>
In-Reply-To: <428099.patch.ce437b8a4f3f@nixpkgs.nixlore.dev>
References: <428099@nixpkgs.nixlore.dev> <428099.patch.ce437b8a4f3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428099#discussion_r2233257661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logisim-ita/package.nix b/pkgs/by-name/lo/logisim-ita/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    })
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    makeBinaryWrapper ${jre}/bin/java $out/bin/logisim-ita \

Can we use a minimal jre instead?
