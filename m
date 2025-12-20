From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picoshare: init at 1.5.1
Date: Sat, 20 Dec 2025 07:58:19 +0000
Message-ID: <472616.rc2636921801@nixpkgs.nixlore.dev>
In-Reply-To: <472616.patch.329053fcf7c8@nixpkgs.nixlore.dev>
References: <472616@nixpkgs.nixlore.dev> <472616.patch.329053fcf7c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472616#discussion_r2636921801
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picoshare/package.nix b/pkgs/by-name/pi/picoshare/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  buildGoModule,
> +  fetchFromGitHub,
> +  nix-update-script,
> +
> +  litestream,
> +
> +  litestreamSupport ? false,
> +  ...

```suggestion
```
