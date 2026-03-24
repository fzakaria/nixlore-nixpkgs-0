From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-tlpa: init at 0.2
Date: Tue, 24 Mar 2026 01:45:42 +0000
Message-ID: <501822.rc2978530352@nixpkgs.nixlore.dev>
In-Reply-To: <501822.patch.1d8e3f3d81e2@nixpkgs.nixlore.dev>
References: <501822@nixpkgs.nixlore.dev> <501822.patch.1d8e3f3d81e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501822#discussion_r2978530352
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-tlpa/package.nix b/pkgs/by-name/ri/rime-tlpa/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +      and 閩拼方案 (MP), as well as Zhuyin (注音) and Fanqie (反切) phonetic annotations.
> +    '';
> +    homepage = "https://github.com/AlanJui/rime-tlpa";
> +
> +    # Packages are assumed unfree unless explicitly indicated otherwise
> +    license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [ maikotan ];
> +    platforms = lib.platforms.all;

No need to add this if the package doesn't have any binaries.
