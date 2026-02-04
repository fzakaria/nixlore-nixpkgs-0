From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaiiu-immich-proxy: init at 0.1.0 and module
Date: Wed, 04 Feb 2026 15:57:00 +0000
Message-ID: <485983.rc2764732563@nixpkgs.nixlore.dev>
In-Reply-To: <485983.rc2761626211@nixpkgs.nixlore.dev>
References: <485983@nixpkgs.nixlore.dev> <485983.rc2761626211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485983#discussion_r2764732563
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaiiu-immich-proxy/package.nix b/pkgs/by-name/ya/yaiiu-immich-proxy/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  vendorHash = null;
> +
> +  preBuild = ''
> +    cd immich-proxy
> +  '';
> +
> +  postFixup = ''
> +    mv $out/bin/immich-proxy $out/bin/yaiiu-immixh-proxy

Because "immich-proxy" is a very generic name that could make people think it's official or even eventually cause two programs with the same name which could be confusing to users. "yaiiu-immich-proxy" makes it clearer that it's a yaiiu thing. ("immixh" was a typo)
