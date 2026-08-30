From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitfourchette: init at 1.11.0
Date: Sun, 30 Aug 2026 15:57:50 +0000
Message-ID: <533880.rc3889832957@nixpkgs.nixlore.dev>
In-Reply-To: <533880.rc3888120945@nixpkgs.nixlore.dev>
References: <533880@nixpkgs.nixlore.dev> <533880.rc3888120945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533880#discussion_r3889832957
X-GitHub-Login: felbinger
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

I'll assume he's going to prefer as you had it before. Global should being avoided whenever possible, similar too https://github.com/NixOS/nixpkgs/issues/208242
