From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycurl-requests: init at 0.5.0
Date: Wed, 17 Sep 2025 15:04:12 +0000
Message-ID: <443760.rc2355847197@nixpkgs.nixlore.dev>
In-Reply-To: <443760.rc2355829957@nixpkgs.nixlore.dev>
References: <443760@nixpkgs.nixlore.dev> <443760.rc2355829957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443760#discussion_r2355847197
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycurl-requests/default.nix b/pkgs/development/python-modules/pycurl-requests/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    setuptools
> +  ];
> +
> +  dependencies = [
> +    chardet
> +    pycurl
> +  ];
> +

Tests added!
