From: "nettika-cat" <nettika-cat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ugdb: init at 0.1.12
Date: Wed, 18 Feb 2026 04:02:34 +0000
Message-ID: <491549.rc2820239301@nixpkgs.nixlore.dev>
In-Reply-To: <491549.patch.950c2f9c3760@nixpkgs.nixlore.dev>
References: <491549@nixpkgs.nixlore.dev> <491549.patch.950c2f9c3760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491549#discussion_r2820239301
X-GitHub-Login: nettika-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ug/ugdb/package.nix b/pkgs/by-name/ug/ugdb/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  cargoHash = "sha256-+J4gwjQXB905yk4b2GwpamXO/bHpwqMxw6GsnusbJKU=";
> +
> +  RUSTONIG_SYSTEM_LIBONIG = 1;
> +
> +  # Upstream has a failing test :<
> +  doCheck = false;
> +
> +  meta = with lib; {

Minor: consider adding a `meta.changelog`
