From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.prefab-ui: init at 0.19.1
Date: Tue, 05 May 2026 00:07:53 +0000
Message-ID: <510123.rc3185251372@nixpkgs.nixlore.dev>
In-Reply-To: <510123.rc3185191850@nixpkgs.nixlore.dev>
References: <510123@nixpkgs.nixlore.dev> <510123.rc3185191850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510123#discussion_r3185251372
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/saleor/package.nix b/pkgs/by-name/sa/saleor/package.nix
> @@ -0,0 +1,301 @@
> [...]
> +        'db = sqlite3.connect(os.path.join("data", "db.sqlite3"))' \
> +        'db = sqlite3.connect(os.path.join(settings.DATA_DIR, "db.sqlite3"))'
> +
> +    # Place the version.txt file inside of the bookmarks package
> +    # so that it can be installed by setuptools alongside the package
> +    # in the Nix store.
> +    mv version.txt bookmarks/version.txt
> +  '';

agh... I'm sorry, this was yet another mistake on my part. I'm working on several different packages in my local checkout of nixpkgs and I accidentally committed an unrelated package to this branch. Sorry about that @GaetanLepage
