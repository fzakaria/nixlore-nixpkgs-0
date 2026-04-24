From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] veila: init at 0.4.0
Date: Fri, 24 Apr 2026 17:47:29 +0000
Message-ID: <511803.rc3139413205@nixpkgs.nixlore.dev>
In-Reply-To: <511803.patch.a4290796278c@nixpkgs.nixlore.dev>
References: <511803@nixpkgs.nixlore.dev> <511803.patch.a4290796278c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511803#discussion_r3139413205
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veila/package.nix b/pkgs/by-name/ve/veila/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Screen locker for Wayland compositors";
> +    homepage = "https://naurissteins.com/veila";
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.linux;
> +    mainProgram = "veila";
> +  };

You need to add yourself as maintainer of this package.
Given you are a new contributor, please create a new commit **before** the one adding the package, where you add yourself to `maintainers/maintainers-list.nix`.
