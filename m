From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextvi: init at 2.1
Date: Sun, 02 Nov 2025 21:08:31 +0000
Message-ID: <457879.rc2485020369@nixpkgs.nixlore.dev>
In-Reply-To: <457879.patch.d8486c1e5242@nixpkgs.nixlore.dev>
References: <457879@nixpkgs.nixlore.dev> <457879.patch.d8486c1e5242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457879#discussion_r2485020369
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextvi/package.nix b/pkgs/by-name/ne/nextvi/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  meta = {
> +    description = "Next version of neatvi (a small vi/ex editor)";
> +    homepage = "https://github.com/kyx0r/nextvi";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.unix;
> +    maintainers = [ lib.maintainers.sikmir ];
> +    mainProgram = "vi";

```suggestion
    mainProgram = "nextvi";
```

editor packages shouldn't do this by default
