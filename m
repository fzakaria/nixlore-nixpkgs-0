From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpgframework: init at 5.6.1; commlink6: init at 1.14.0
Date: Sat, 28 Nov 2026 11:25:46 +0000
Message-ID: <589177.rc4726769999@nixpkgs.nixlore.dev>
In-Reply-To: <589177.rc4721014210@nixpkgs.nixlore.dev>
References: <589177@nixpkgs.nixlore.dev> <589177.rc4721014210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589177#discussion_r4726769999
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpgframework/package.nix b/pkgs/by-name/rp/rpgframework/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    repo = "rpgframework";
> +    rev = "${finalAttrs.version}";
> +    hash = "sha256-1saqFKaUVDcH4BPvZrmxcvb1GN/4OG+32U1m97n60Vc=";
> +  };
> +
> +  mvnHash = "sha256-ClITqfTazkch+G7RuD1xpnc9216zIJdSegi2nS/pvPA=";
> +
> +  nativeBuildInputs = [ makeWrapper ];

done
