From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ibind: init at 0.1.22
Date: Wed, 25 Feb 2026 17:57:06 +0000
Message-ID: <492576.rc2854527763@nixpkgs.nixlore.dev>
In-Reply-To: <492576.rc2835560432@nixpkgs.nixlore.dev>
References: <492576@nixpkgs.nixlore.dev> <492576.rc2835560432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492576#discussion_r2854527763
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibind/default.nix b/pkgs/development/python-modules/ibind/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  pythonRelaxDeps = [
> +    "requests"
> +    "websocket-client"
> +  ];
> +
> +  pythonImportsCheck = [ "ibind" ];
> +

Ok, yeah, I couldn’t figure out how to run them, as there were no docs. But turned out to be pretty easy.
