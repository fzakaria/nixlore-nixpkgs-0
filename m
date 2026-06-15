From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zine-ssg: init at 0.11.2
Date: Mon, 15 Jun 2026 06:35:02 +0000
Message-ID: <498534.rc3411444445@nixpkgs.nixlore.dev>
In-Reply-To: <498534.patch.b07650be4b88@nixpkgs.nixlore.dev>
References: <498534@nixpkgs.nixlore.dev> <498534.patch.b07650be4b88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498534#discussion_r3411444445
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zine-ssg/deps.nix b/pkgs/by-name/zi/zine-ssg/deps.nix
> @@ -0,0 +1,175 @@
> [...]
> +    path = fetchgit {
> +      url = "https://github.com/kristoff-it/tracy";
> +      rev = "67d2d89e351048c76fc6d161e0ac09d8a831dc60";
> +      hash = "sha256-BKo1bhua/u+f5Z//ailur5aSHZWp3GiC0iwmVLrGZkE=";
> +    };
> +  }
> +  {
> +    name = "tree_sitter-0.22.4-150-g7e3f5726-z0LhyGeG1y67PeOltaplVkxRNT2jMMexQhbUlrh0vdxM";

This is what it fails on, understandably as that URL is a bit of a monstrosity... it errors with HTTP 618, which I understand to indicate an expired token.
