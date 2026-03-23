From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jwt_tool: init at 2.3.0
Date: Mon, 23 Mar 2026 19:40:51 +0000
Message-ID: <502043.rc2977184198@nixpkgs.nixlore.dev>
In-Reply-To: <502043.rc2973215106@nixpkgs.nixlore.dev>
References: <502043@nixpkgs.nixlore.dev> <502043.rc2973215106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502043#discussion_r2977184198
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cprint/default.nix b/pkgs/development/python-modules/cprint/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +}:
> +
> +buildPythonPackage {
> +  pname = "cprint";
> +  version = "1.2.2";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {

No worries.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package

> Is the software actively maintained upstream? Especially packages that are security-critical, rely on fast-moving dependencies, or affect data integrity should see regular maintenance.
