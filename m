From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.darabonba-core: init at 1.0.7
Date: Fri, 26 Jun 2026 03:13:21 +0000
Message-ID: <535438.rc3478918771@nixpkgs.nixlore.dev>
In-Reply-To: <535438.patch.ba59ca8b4063@nixpkgs.nixlore.dev>
References: <535438@nixpkgs.nixlore.dev> <535438.patch.ba59ca8b4063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535438#discussion_r3478918771
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/darabonba-core/default.nix b/pkgs/development/python-modules/darabonba-core/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchPypi {
> +    pname = "darabonba_core";
> +    inherit (finalAttrs) version;
> +    hash = "sha256-wt4u4mBoK0wIyexneT3maivfMWNjuRZfFSuayqFrTcM=";
> +  };

the `Pypi` download probably doesn't include the tests. if you download from github I'm sure you'll get them.
