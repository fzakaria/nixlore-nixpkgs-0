From: "freeman94" <freeman94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] sfptpd: init at 3.9.0.1007
Date: Sat, 07 Mar 2026 16:01:06 +0000
Message-ID: <497585.rc2899941033@nixpkgs.nixlore.dev>
In-Reply-To: <497585@nixpkgs.nixlore.dev>
References: <497585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497585#discussion_r2899941033
X-GitHub-Login: freeman94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sf/sfptpd/package.nix b/pkgs/by-name/sf/sfptpd/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 build/sfptpd $out/bin/sfptpd
> +    install -Dm755 build/sfptpdctl $out/bin/sfptpdctl

done
