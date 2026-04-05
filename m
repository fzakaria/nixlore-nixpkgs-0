From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnfinder: init at 1.1.6
Date: Sun, 05 Apr 2026 06:48:30 +0000
Message-ID: <506865.rc3036501252@nixpkgs.nixlore.dev>
In-Reply-To: <506865.patch.ef96e14d1a42@nixpkgs.nixlore.dev>
References: <506865@nixpkgs.nixlore.dev> <506865.patch.ef96e14d1a42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506865#discussion_r3036501252
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnfinder/package.nix b/pkgs/by-name/gn/gnfinder/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "gnfinder";
> +  version = "1.1.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "gnames";
> +    repo = "gnfinder";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
