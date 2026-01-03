From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] We10XOS-cursors: init at 0-unstable-2026-01-02
Date: Sat, 03 Jan 2026 22:52:57 +0000
Message-ID: <476444.rc2659196004@nixpkgs.nixlore.dev>
In-Reply-To: <476444.patch.10bb35752086@nixpkgs.nixlore.dev>
References: <476444@nixpkgs.nixlore.dev> <476444.patch.10bb35752086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476444#discussion_r2659196004
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/we10xos-cursors/package.nix b/pkgs/by-name/we/we10xos-cursors/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "We10XOS cursors for linux desktops";
> +    homepage = "https://github.com/yeyushengfan258/We10XOS-cursors";
> +    license = lib.licenses.gpl3Only;
> +    platforms = lib.platforms.linux;
> +    maintainers = [ ];

Consider adding yourself :)
