From: "hawkrives" <hawkrives@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] t2sz: init at 1.1.2
Date: Tue, 30 Dec 2025 01:01:52 +0000
Message-ID: <474976.rc2652021691@nixpkgs.nixlore.dev>
In-Reply-To: <474976.rc2651977211@nixpkgs.nixlore.dev>
References: <474976@nixpkgs.nixlore.dev> <474976.rc2651977211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474976#discussion_r2652021691
X-GitHub-Login: hawkrives
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t2/t2sz/package.nix b/pkgs/by-name/t2/t2sz/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +      enabling fast seeking and extraction of individual files without decompressing the entire archive.
> +    '';
> +    homepage = "https://github.com/martinellimarco/t2sz";
> +    license = licenses.gpl3Only;
> +    maintainers = [ lib.maintainers.bjornfor ];
> +    mainProgram = "t2sz";
> +    platforms = platforms.unix;
> +  };

Wow, I added myself to the maintainers list, then promptly forgot to actually use my entry… fixing, thanks!
