From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophertube: init at 2.8.0
Date: Thu, 18 Sep 2025 12:49:08 +0000
Message-ID: <433755.rc2359088073@nixpkgs.nixlore.dev>
In-Reply-To: <433755.patch.d80652857e53@nixpkgs.nixlore.dev>
References: <433755@nixpkgs.nixlore.dev> <433755.patch.d80652857e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433755#discussion_r2359088073
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophertube/package.nix b/pkgs/by-name/go/gophertube/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  buildGoModule,
> +  fetchFromGitHub,
> +  yt-dlp,
> +  mpv,
> +  fzf,
> +  chafa,
> +  makeBinaryWrapper,
> +}:

```suggestion
  versionCheckHook,
}:
```
