From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yandexmusic: init at 5.67.0
Date: Thu, 11 Sep 2025 06:06:29 +0000
Message-ID: <441840.rc2338742675@nixpkgs.nixlore.dev>
In-Reply-To: <441840.patch.735e01cbccb4@nixpkgs.nixlore.dev>
References: <441840@nixpkgs.nixlore.dev> <441840.patch.735e01cbccb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441840#discussion_r2338742675
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yandexmusic/package.nix b/pkgs/by-name/ya/yandexmusic/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  unpackPhase = ''
> +    runHook preUnpack
> +
> +    dpkg -X $src ./;
> +
> +    runHook postUnpack
> +  '';

```suggestion
```
no need
