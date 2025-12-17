From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cavasik: init at 3.2.0
Date: Wed, 17 Dec 2025 01:32:01 +0000
Message-ID: <470887.rc2625281364@nixpkgs.nixlore.dev>
In-Reply-To: <470887.rc2623978984@nixpkgs.nixlore.dev>
References: <470887@nixpkgs.nixlore.dev> <470887.rc2623978984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470887#discussion_r2625281364
X-GitHub-Login: StarryReverie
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

My bad. I didn't expect that tests won't be run automatically even in the presence of the build hook.
