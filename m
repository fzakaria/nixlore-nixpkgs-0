From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] riotx: init at 1.15.0; riot-redis: drop
Date: Wed, 01 Jul 2026 19:38:31 +0000
Message-ID: <529257.rc3508604783@nixpkgs.nixlore.dev>
In-Reply-To: <529257.rc3448562909@nixpkgs.nixlore.dev>
References: <529257@nixpkgs.nixlore.dev> <529257.rc3448562909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529257#discussion_r3508604783
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/riotx/package.nix b/pkgs/by-name/ri/riotx/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  buildInputs = [ jre_headless ];
> +
> +  postPatch = ''
> +    substituteInPlace bin/riotx \
> +      --replace-fail 'JAVA_HOME=$APP_HOME' 'JAVA_HOME=${jre_headless}'
> +  '';
> +
> +  installPhase = ''

https://github.com/NixOS/nixpkgs/pull/529257#issuecomment-4852900449
