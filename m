From: "robinheghan" <robinheghan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gren: 0.6.1 -> 0.6.2
Date: Tue, 05 Aug 2025 05:21:15 +0000
Message-ID: <431013.rc2253137301@nixpkgs.nixlore.dev>
In-Reply-To: <431013.rc2252572364@nixpkgs.nixlore.dev>
References: <431013@nixpkgs.nixlore.dev> <431013.rc2252572364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431013#discussion_r2253137301
X-GitHub-Login: robinheghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gren/update.sh b/pkgs/by-name/gr/gren/update.sh
> @@ -22,3 +22,7 @@ cabal2nix 'https://github.com/gren-lang/compiler.git' --revision "${latest_versi
>  nixfmt "${backend_derivation_file}"
>  
>  echo 'Finished backend generation.'
> +
> +echo "Updating frontend to version ${latest_version}"
> +
> +nix-update gren --version "${latest_version}"

I decided to stop creating `blob-${version}` tags upstream, as it caused issues in asdf in addition to nix.

From now on, there will no longer be any `blob-` tags.

If not for that, I'd agree with you.
