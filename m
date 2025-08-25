From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lofreq: init at 2.1.5
Date: Mon, 25 Aug 2025 21:18:42 +0000
Message-ID: <436891.rc2299163913@nixpkgs.nixlore.dev>
In-Reply-To: <436891.patch.c706f92f875a@nixpkgs.nixlore.dev>
References: <436891@nixpkgs.nixlore.dev> <436891.patch.c706f92f875a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436891#discussion_r2299163913
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lofreq/package.nix b/pkgs/by-name/lo/lofreq/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    "--disable-tools"
> +  ];
> +
> +  # does have tests, but those rely on some `data` directory i can't seem to find
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {

Lets avoid the `with lib;` on meta, and move it to single expressions
