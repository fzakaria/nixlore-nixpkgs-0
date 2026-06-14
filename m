From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bobby: init at 50.0.2
Date: Sun, 14 Jun 2026 10:50:41 +0000
Message-ID: <530420.rc3409413990@nixpkgs.nixlore.dev>
In-Reply-To: <530420.patch.08cae25447ef@nixpkgs.nixlore.dev>
References: <530420@nixpkgs.nixlore.dev> <530420.patch.08cae25447ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530420#discussion_r3409413990
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bobby/package.nix b/pkgs/by-name/bo/bobby/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    libadwaita
> +    sqlite
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace Cargo.toml \
> +      --replace-fail ', features = ["bundled"]' ""
> +  '';

Could you check if this is still necessary and add a comment on why this was done if it is?
