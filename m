From: "Ezjfc" <Ezjfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] animdustry: init at 1.2-unstable-2025-09-18
Date: Mon, 25 Aug 2025 16:34:30 +0000
Message-ID: <436806.rc2298573345@nixpkgs.nixlore.dev>
In-Reply-To: <436806.rc2298536971@nixpkgs.nixlore.dev>
References: <436806@nixpkgs.nixlore.dev> <436806.rc2298536971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436806#discussion_r2298573345
X-GitHub-Login: Ezjfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/animdustry/package.nix b/pkgs/by-name/an/animdustry/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    in
> +    makeDesktopItem {
> +      inherit name icon exec;
> +      desktopName = name;
> +      categories = [ "Game" ];
> +    };
> +
> +  meta = with lib; {

Seems like it is still needed by `    maintainers = with maintainers; [` at line 118.
