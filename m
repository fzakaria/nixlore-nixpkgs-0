From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] objection: init at 1.12.3
Date: Sun, 08 Feb 2026 05:30:52 +0000
Message-ID: <436279.rc2778599414@nixpkgs.nixlore.dev>
In-Reply-To: <436279.patch.543ad25765ab@nixpkgs.nixlore.dev>
References: <436279@nixpkgs.nixlore.dev> <436279.patch.543ad25765ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436279#discussion_r2778599414
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/litecli/default.nix b/pkgs/development/python-modules/litecli/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  sqlparse,
> +  configobj,
> +  cli-helpers,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "litecli";
> +  version = "1.12.3";

There's a new version [1.17.1](https://github.com/dbcli/litecli/releases/tag/v1.17.1)
