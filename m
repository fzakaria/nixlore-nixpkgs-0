From: "joe-saronic" <joe-saronic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.pytest-assume: init at 2.4.3
Date: Mon, 02 Feb 2026 02:42:59 +0000
Message-ID: <486120.rc2752323738@nixpkgs.nixlore.dev>
In-Reply-To: <486120.rc2752245347@nixpkgs.nixlore.dev>
References: <486120@nixpkgs.nixlore.dev> <486120.rc2752245347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486120#discussion_r2752323738
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-assume/default.nix b/pkgs/development/python-modules/pytest-assume/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "pytest-assume";
> +  version = "2.4.3";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "astraw38";
> +    repo = "pytest-assume";
> +    rev = "2b0efaa108c92f3ec2514a8fb7816035ed7e3589";

I made this change (along with the others), but isn't this theoretically more likely to break the package if the upstream ever cheats and moves the git tag? Of course the hash will protect us, but this commit hash wouldn't change.
