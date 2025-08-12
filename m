From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.typed-argparse: init at 0.3.1-unstable-2025-05-09
Date: Tue, 12 Aug 2025 08:46:15 +0000
Message-ID: <432796.rc2269148036@nixpkgs.nixlore.dev>
In-Reply-To: <432796.rc2268105786@nixpkgs.nixlore.dev>
References: <432796@nixpkgs.nixlore.dev> <432796.rc2268105786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432796#discussion_r2269148036
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typed-argparse/default.nix b/pkgs/development/python-modules/typed-argparse/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    pname = name;
> +    inherit version;
> +    hash = "sha256-OqxhyqUCBuCA0JoAw/5VK8TmQnOb6u+J9fjBExtdWv4=";
> +  };

Done! I've also bumped to the tip of their master branch, given (a) they aren't tagging releases and I don't want to have to do a commit-by-commit comparison to see what commit matches what they uploaded to Pypi, and (b) the latest commit adds support for Python 3.13, which I think we want.
