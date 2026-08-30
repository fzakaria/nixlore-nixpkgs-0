From: "3j14" <3j14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitfourchette: init at 1.11.0
Date: Sun, 30 Aug 2026 14:00:34 +0000
Message-ID: <533880.rc3889564886@nixpkgs.nixlore.dev>
In-Reply-To: <533880.rc3888120945@nixpkgs.nixlore.dev>
References: <533880@nixpkgs.nixlore.dev> <533880.rc3888120945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533880#discussion_r3889564886
X-GitHub-Login: 3j14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitfourchette/package.nix b/pkgs/by-name/gi/gitfourchette/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    pyqt6
> +    pytest
> +    pytest-qt
> +    pytest-xdist
> +    pygments
> +    mfusepy
> +    ;
> +in

Thanks for your feedback!

This was actually a suggestion by @felbinger. Before, I had a `with python3Packages` for each list that uses `python3Packages` (see 3a4402fbd0e4404c1928f45c8d9343eb0adf708b, an older version of my commit).

Are you suggesting to use a global `with python3Packages` instead?
