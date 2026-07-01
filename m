From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] future-cursors: init
Date: Wed, 01 Jul 2026 06:54:59 +0000
Message-ID: <519926.rc3503848466@nixpkgs.nixlore.dev>
In-Reply-To: <519926.patch.6f8419187f6b@nixpkgs.nixlore.dev>
References: <519926@nixpkgs.nixlore.dev> <519926.patch.6f8419187f6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519926#discussion_r3503848466
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/future-cursors/package.nix b/pkgs/by-name/fu/future-cursors/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Future cursors for linux desktops";
> +    homepage = "https://github.com/yeyushengfan258/future-cursors";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ gambled23 ];

You also need to add yourself to maintainer-list.nix
