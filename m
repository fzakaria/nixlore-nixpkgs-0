From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phira{,-unwrapped,-free}: init at 0.6.7
Date: Sat, 19 Jul 2025 07:31:01 +0000
Message-ID: <426525.rc2217192054@nixpkgs.nixlore.dev>
In-Reply-To: <426525.rc2217177966@nixpkgs.nixlore.dev>
References: <426525@nixpkgs.nixlore.dev> <426525.rc2217177966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426525#discussion_r2217192054
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phira/package.nix b/pkgs/by-name/ph/phira/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +        fi
> +      '
> +  '';
> +
> +  meta = {
> +    description = "Rhythm game with custom charts and multiplayer";
> +    homepage = "https://github.com/TeamFlos/phira";
> +    license = lib.licenses.gpl3;

Good and important question. Let's wait for upstream developers to respond. Also could you please ask them about whether they are using GPL-3.0-or-later or GPL-3.0-only in the issue?
