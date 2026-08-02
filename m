From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raindrop: init at 5.7.9
Date: Sun, 02 Aug 2026 12:25:00 +0000
Message-ID: <548272.rc3698995780@nixpkgs.nixlore.dev>
In-Reply-To: <548272.patch.1b67d588c432@nixpkgs.nixlore.dev>
References: <548272@nixpkgs.nixlore.dev> <548272.patch.1b67d588c432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548272#discussion_r3698995780
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raindrop/package.nix b/pkgs/by-name/ra/raindrop/package.nix
> @@ -0,0 +1,138 @@
> +# Two-step build: raindropio/app (webapp) and raindropio/desktop (shell).
> +# They are two separate projects upstream with their own package.json files.

comment can be inferred from the build script
```suggestion
```
