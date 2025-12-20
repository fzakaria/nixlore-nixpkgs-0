From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smoked-salmon: init at 0.9.7.4
Date: Sat, 20 Dec 2025 16:27:39 +0000
Message-ID: <472425.rc2637203023@nixpkgs.nixlore.dev>
In-Reply-To: <472425.rc2636995367@nixpkgs.nixlore.dev>
References: <472425@nixpkgs.nixlore.dev> <472425.rc2636995367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472425#discussion_r2637203023
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycambia/default.nix b/pkgs/development/python-modules/pycambia/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pname = "pycambia";
> +  version = "0.1.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "KyokoMiki";
> +    repo = "pycambia";
> +    rev = version;

Yes, fixed.
