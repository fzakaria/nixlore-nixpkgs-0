From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.typed-argparse: init at 0.3.1-unstable-2025-05-09
Date: Tue, 12 Aug 2025 08:03:57 +0000
Message-ID: <432796.rc2269038615@nixpkgs.nixlore.dev>
In-Reply-To: <432796.rc2268963114@nixpkgs.nixlore.dev>
References: <432796@nixpkgs.nixlore.dev> <432796.rc2268963114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432796#discussion_r2269038615
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typed-argparse/default.nix b/pkgs/development/python-modules/typed-argparse/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "typed-argparse";
> +  version = "0.3.1";
> +
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    pname = name;

I'm gonna fix that in the next commit when I move over to using `fetchFromGitHub`…
