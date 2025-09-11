From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yandexmusic: init at 5.67.0
Date: Thu, 11 Sep 2025 09:04:57 +0000
Message-ID: <441840.rc2339624927@nixpkgs.nixlore.dev>
In-Reply-To: <441840.patch.735e01cbccb4@nixpkgs.nixlore.dev>
References: <441840@nixpkgs.nixlore.dev> <441840.patch.735e01cbccb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441840#discussion_r2339624927
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yandexmusic/package.nix b/pkgs/by-name/ya/yandexmusic/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    license = lib.licenses.unfree;
> +    mainProgram = "yandexmusic";
> +    maintainers = with lib.maintainers; [
> +      maxmosk
> +    ];
> +    platforms = [
> +      "x86_64-linux"
> +    ];

Add mainProgram
