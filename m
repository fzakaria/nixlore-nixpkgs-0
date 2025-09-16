From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seniorpw: init at 0.8.1
Date: Tue, 16 Sep 2025 07:35:11 +0000
Message-ID: <442983.rc2351242676@nixpkgs.nixlore.dev>
In-Reply-To: <442983.patch.6b4d87c084f5@nixpkgs.nixlore.dev>
References: <442983@nixpkgs.nixlore.dev> <442983.patch.6b4d87c084f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442983#discussion_r2351242676
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seniorpw/package.nix b/pkgs/by-name/se/seniorpw/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace-fail '--locked ' '--offline ' \
> +      --replace-fail '$(PREFIX)/local/bin' '$(PREFIX)/bin' \
> +      --replace-fail '$(PREFIX)/local/share' '$(PREFIX)/share'
> +  '';
> +
> +  buildPhase = "make";

no need
