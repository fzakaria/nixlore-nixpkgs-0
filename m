From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copyparty: init at 1.19.20
Date: Sat, 01 Nov 2025 06:37:24 +0000
Message-ID: <457402.rc2483156027@nixpkgs.nixlore.dev>
In-Reply-To: <457402.r3406901416@nixpkgs.nixlore.dev>
References: <457402@nixpkgs.nixlore.dev> <457402.r3406901416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457402#discussion_r2483156027
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/partftpy-copyparty/default.nix b/pkgs/development/python-modules/partftpy-copyparty/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  setuptools,
> +}:
> +buildPythonPackage rec {
> +  pname = "partftpy-copyparty";
> +  version = "0.4.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/9001/partftpy/releases/download/v${version}/partftpy-${version}.tar.gz";

`fetchFromGitHub` is more preferred. ~~Especially because this repo has no signs on how releases are made (usually devs set up an automated release workflow in GH Actions), which doesn't look trustworthy~~
