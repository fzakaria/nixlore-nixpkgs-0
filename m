From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ccxt: init at 4.5.20
Date: Mon, 29 Dec 2025 23:50:25 +0000
Message-ID: <464708.rc2651953709@nixpkgs.nixlore.dev>
In-Reply-To: <464708.patch.1ad0d1ca32a8@nixpkgs.nixlore.dev>
References: <464708@nixpkgs.nixlore.dev> <464708.patch.1ad0d1ca32a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464708#discussion_r2651953709
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ccxt/default.nix b/pkgs/development/python-modules/ccxt/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  yarl,
> +  typing-extensions,
> +  coincurve,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "ccxt";
> +  version = "4.5.20";

Can you bump the version to the newly released [v4.5.30](https://github.com/ccxt/ccxt/releases/tag/v4.5.30)?
