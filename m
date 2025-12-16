From: "prauscher" <prauscher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl_wmbus: init at 1.1.0
Date: Tue, 16 Dec 2025 17:35:22 +0000
Message-ID: <470684.rc2624164610@nixpkgs.nixlore.dev>
In-Reply-To: <470684.rc2621517556@nixpkgs.nixlore.dev>
References: <470684@nixpkgs.nixlore.dev> <470684.rc2621517556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470684#discussion_r2624164610
X-GitHub-Login: prauscher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtl_wmbus/package.nix b/pkgs/by-name/rt/rtl_wmbus/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    "CHANGES="
> +  ];
> +
> +  # make install would use /usr/bin
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp build/rtl_wmbus $out/bin
> +  '';

Thanks, done :)
