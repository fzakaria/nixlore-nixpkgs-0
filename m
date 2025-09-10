From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pixelmatch: init at 0.3.0 and fix folium
Date: Wed, 10 Sep 2025 11:27:44 +0000
Message-ID: <439528.rc2336444436@nixpkgs.nixlore.dev>
In-Reply-To: <439528.rc2331223059@nixpkgs.nixlore.dev>
References: <439528@nixpkgs.nixlore.dev> <439528.rc2331223059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439528#discussion_r2336444436
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pixelmatch/default.nix b/pkgs/development/python-modules/pixelmatch/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pname = "pixelmatch";
> +  version = "0.3.0";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchgit {
> +    url = "https://github.com/${owner}/${repo}.git";

It is very subjective, but I lean to what sikmir is saying.
