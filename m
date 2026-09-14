From: "3j14" <3j14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitfourchette: init at 1.11.0
Date: Mon, 14 Sep 2026 11:55:53 +0000
Message-ID: <533880.rc4004872493@nixpkgs.nixlore.dev>
In-Reply-To: <533880.rc3888120945@nixpkgs.nixlore.dev>
References: <533880@nixpkgs.nixlore.dev> <533880.rc3888120945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533880#discussion_r4004872493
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

@felbinger thanks for referencing this! I think that makes a lot of sense. I changed it now once again. I think in the end it just comes down to preference, maintainability, and readability. But either way works in principle.
