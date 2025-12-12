From: "wariuccio" <wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.miniflux: init at 1.1.4
Date: Fri, 12 Dec 2025 17:56:36 +0000
Message-ID: <470195.rc2615110249@nixpkgs.nixlore.dev>
In-Reply-To: <470195.rc2614967924@nixpkgs.nixlore.dev>
References: <470195@nixpkgs.nixlore.dev> <470195.rc2614967924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470195#discussion_r2615110249
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/miniflux/default.nix b/pkgs/development/python-modules/miniflux/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  dependencies = [ requests ];
> +  meta = {
> +    description = "Miniflux Python API Client";
> +    homepage = "https://github.com/miniflux/python-client";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ wariuccio ];
> +  };
> +}

Nevermind, it did run some tests :)
