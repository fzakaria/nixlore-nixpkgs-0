From: "skaphi" <skaphi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtklib-ex: init at 2.5.0
Date: Tue, 19 Aug 2025 13:48:48 +0000
Message-ID: <434823.rc2285337411@nixpkgs.nixlore.dev>
In-Reply-To: <434823.rc2285078678@nixpkgs.nixlore.dev>
References: <434823@nixpkgs.nixlore.dev> <434823.rc2285078678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434823#discussion_r2285337411
X-GitHub-Login: skaphi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtklib-explorer/package.nix b/pkgs/by-name/rt/rtklib-explorer/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ];
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "RTKLIB explorer";

Is it fine to package the command line utilities, the qt programs and the library in the same package as I am doing now, or is there any advantage to packaging the qt apps separately like one AUR package did?
