From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cavasik: init at 3.2.0
Date: Tue, 16 Dec 2025 16:34:27 +0000
Message-ID: <470887.rc2623978984@nixpkgs.nixlore.dev>
In-Reply-To: <470887.patch.4bdef930ac56@nixpkgs.nixlore.dev>
References: <470887@nixpkgs.nixlore.dev> <470887.patch.4bdef930ac56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470887#discussion_r2623978984
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cavasik/package.nix b/pkgs/by-name/ca/cavasik/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    libadwaita
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace src/cava.py \
> +      --replace-fail '"cava"' '"${lib.getExe cava}"'
> +  '';
> +

didn't asked you to remove `meson test`. That's a good to have if it runs.
