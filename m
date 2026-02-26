From: "eetwas" <eetwas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mitmproxy: fix build error and aioquic dependency issue
Date: Thu, 26 Feb 2026 19:36:25 +0000
Message-ID: <494138.rc2860937079@nixpkgs.nixlore.dev>
In-Reply-To: <494138.rc2860618502@nixpkgs.nixlore.dev>
References: <494138@nixpkgs.nixlore.dev> <494138.rc2860618502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494138#discussion_r2860937079
X-GitHub-Login: eetwas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
> @@ -37,6 +40,18 @@
> [...]
> +  aioquic' = aioquic.overrideAttrs (old: rec {
> +    version = "1.2.0";
> +    src = fetchPypi {
> +      pname = "aioquic";
> +      inherit version;
> +      hash = "sha256-+RJjuz9xlIxciRW01Q7jcABPIKQW9n+rPcyQVWx+cZk=";
> +    };
> +  });

cc  #494462
