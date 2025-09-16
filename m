From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mhabit: init at 1.21.0+118
Date: Tue, 16 Sep 2025 04:31:41 +0000
Message-ID: <426803.rc2350735558@nixpkgs.nixlore.dev>
In-Reply-To: <426803.rc2311495947@nixpkgs.nixlore.dev>
References: <426803@nixpkgs.nixlore.dev> <426803.rc2311495947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426803#discussion_r2350735558
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mh/mhabit/package.nix b/pkgs/by-name/mh/mhabit/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    '';
> +    homepage = "https://github.com/FriesI23/mhabit";
> +    changelog = "https://github.com/FriesI23/mhabit/blob/${src.tag}/CHANGELOG.md";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ yiyu ];
> +    mainProgram = "mhabit";
> +    platforms = lib.platforms.all;
> +    badPlatforms = lib.platforms.darwin;

I can't seem to find info with regard to this from the upstream, tho.  Did I miss anything?
