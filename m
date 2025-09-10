From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pixelmatch: init at 0.3.0 and fix folium
Date: Wed, 10 Sep 2025 12:03:55 +0000
Message-ID: <439528.rc2336531437@nixpkgs.nixlore.dev>
In-Reply-To: <439528.rc2331223059@nixpkgs.nixlore.dev>
References: <439528@nixpkgs.nixlore.dev> <439528.rc2331223059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439528#discussion_r2336531437
X-GitHub-Login: sikmir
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

Something related: https://github.com/NixOS/nixpkgs/issues/277994

> Just because two things are somehow connected, this connection should not necessarily be converted into the code
