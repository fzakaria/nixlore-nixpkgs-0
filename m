From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {openonload,tcpdirect}: init at 9.0
Date: Mon, 29 Sep 2025 14:46:07 +0000
Message-ID: <443738.rc2388261513@nixpkgs.nixlore.dev>
In-Reply-To: <443738.rc2387865822@nixpkgs.nixlore.dev>
References: <443738@nixpkgs.nixlore.dev> <443738.rc2387865822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443738#discussion_r2388261513
X-GitHub-Login: balsoft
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

@YorikSar commited this line, so I think he's fine with it
