From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysboard: init at 9.9.9-unstable-2025-10-23
Date: Sat, 27 Jun 2026 05:51:32 +0000
Message-ID: <505159.rc3485376383@nixpkgs.nixlore.dev>
In-Reply-To: <505159.patch.6c44d79140d7@nixpkgs.nixlore.dev>
References: <505159@nixpkgs.nixlore.dev> <505159.patch.6c44d79140d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505159#discussion_r3485376383
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysboard/package.nix b/pkgs/by-name/sy/sysboard/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace src/main.cpp \
> +      --replace-fail /usr/share/sys64/board/config.conf $out/share/sys64/board/config.conf
> +    substituteInPlace src/window.cpp \
> +      --replace-fail /usr/share/sys64/board/style.css $out/share/sys64/board/style.css
> +  '';
> +
> +  # make sure we're using the nix paths

```suggestion
```
