From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {openonload,tcpdirect}: init at 9.0
Date: Mon, 29 Sep 2025 12:57:39 +0000
Message-ID: <443738.rc2387865822@nixpkgs.nixlore.dev>
In-Reply-To: <443738.patch.95c6ad063d28@nixpkgs.nixlore.dev>
References: <443738@nixpkgs.nixlore.dev> <443738.patch.95c6ad063d28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443738#discussion_r2387865822
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openonload/package.nix b/pkgs/by-name/op/openonload/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "OpenOnLoad high performance network stack from Solarflare";
> +    homepage = "https://www.openonload.org";
> +    license = lib.licenses.gpl2;
> +    maintainers = with maintainers; [ YorikSar ];

I'm guessing you collaborated with @YorikSar on this, but can we get confirmation that @YorikSar is okay being added as maintainer?
