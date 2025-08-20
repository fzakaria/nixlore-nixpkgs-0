From: "p-louis" <p-louis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-lsp: init at 0.253.10629
Date: Wed, 20 Aug 2025 05:07:51 +0000
Message-ID: <435169.rc2286994300@nixpkgs.nixlore.dev>
In-Reply-To: <435169.rc2286986094@nixpkgs.nixlore.dev>
References: <435169@nixpkgs.nixlore.dev> <435169.rc2286986094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435169#discussion_r2286994300
X-GitHub-Login: p-louis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kotlin-lsp/package.nix b/pkgs/by-name/ko/kotlin-lsp/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    stripRoot = false;
> +    url = "https://download-cdn.jetbrains.com/kotlin-lsp/${version}/kotlin-${version}.zip";
> +    hash = "sha256-LCLGo3Q8/4TYI7z50UdXAbtPNgzFYtmUY/kzo2JCln0=";
> +  };
> +
> +  dontBuild = true;
> +
> +  installPhase = ''

As in empty pre-/postInstall attributes?
