From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.modal: init at 1.3.5
Date: Mon, 30 Mar 2026 22:48:09 +0000
Message-ID: <493089.rc3012564936@nixpkgs.nixlore.dev>
In-Reply-To: <493089.patch.146fb01d7d77@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev> <493089.patch.146fb01d7d77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089#discussion_r3012564936
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/synchronicity/default.nix b/pkgs/development/python-modules/synchronicity/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  build-system = [ hatchling ];
> +  dependencies = [ typing-extensions ];
> +  optional-dependencies.compile = [ sigtools ];
> +
> +  nativeCheckInputs = [
> +    gevent
> +    mypy

Lint only? Not required for test?
