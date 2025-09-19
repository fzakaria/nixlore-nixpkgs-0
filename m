From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] euporie: init at 2.8.12
Date: Fri, 19 Sep 2025 02:39:55 +0000
Message-ID: <440551.rc2361579528@nixpkgs.nixlore.dev>
In-Reply-To: <440551.rc2348204148@nixpkgs.nixlore.dev>
References: <440551@nixpkgs.nixlore.dev> <440551.rc2348204148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440551#discussion_r2361579528
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/euporie/default.nix b/pkgs/development/python-modules/euporie/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +  sixelcrop,
> +  universal-pathlib,
> +  fsspec,
> +  jupytext,
> +  ipykernel,
> +}:
> +
> +buildPythonPackage rec {

Doesn't seem to work, same as jupyter lab/notebook, complaining `ipykernel_launcher` could not be found. Maybe an instance of https://github.com/NixOS/nixpkgs/issues/312487
