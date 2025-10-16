From: "simon-wg" <simon-wg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monaspace: refactor variants into separate packages
Date: Thu, 16 Oct 2025 10:45:50 +0000
Message-ID: <452315.rc2435429205@nixpkgs.nixlore.dev>
In-Reply-To: <452315.rc2434464324@nixpkgs.nixlore.dev>
References: <452315@nixpkgs.nixlore.dev> <452315.rc2434464324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452315#discussion_r2435429205
X-GitHub-Login: simon-wg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monaspace-frozen/package.nix b/pkgs/by-name/mo/monaspace-frozen/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +      and other graphical decorations.
> +
> +      Monaspace offers a more expressive palette for code and the tools we use
> +      to work with it.
> +    '';
> +    homepage = "https://monaspace.githubnext.com/";
> +    license = lib.licenses.ofl;
> +    maintainers = [ ];

The original maintainer removed themself from all packages. Since this was just copied from monaspace I could add myself, but it feels a bit dishonest since I don't currently have any plans to actively maintain packages.
