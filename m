From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pixelmatch: init at 0.3.0 and fix folium
Date: Tue, 09 Sep 2025 08:40:49 +0000
Message-ID: <439528.rc2332538398@nixpkgs.nixlore.dev>
In-Reply-To: <439528.rc2331223059@nixpkgs.nixlore.dev>
References: <439528@nixpkgs.nixlore.dev> <439528.rc2331223059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439528#discussion_r2332538398
X-GitHub-Login: autra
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

I don't mind either way, but is there a reason why the explicit version is to be preferred? Convention or something else?
