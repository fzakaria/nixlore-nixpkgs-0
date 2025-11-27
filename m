From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice-cn: init darwin at 12.1.24031
Date: Thu, 27 Nov 2025 09:40:12 +0000
Message-ID: <465508.rc2567807146@nixpkgs.nixlore.dev>
In-Reply-To: <465508.patch.4aa2e601aa02@nixpkgs.nixlore.dev>
References: <465508@nixpkgs.nixlore.dev> <465508.patch.4aa2e601aa02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465508#discussion_r2567807146
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wpsoffice-cn/update.sh b/pkgs/by-name/wp/wpsoffice-cn/update.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i bash -p nix curl cacert
> +#!nix-shell -i bash -p curl cacert

Why is `nix` removed?  We still need it to convert hash to SRI format.
