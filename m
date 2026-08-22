From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fcitx5-areca: init at 4.0.3
Date: Sat, 22 Aug 2026 18:30:20 +0000
Message-ID: <555032.rc3836719270@nixpkgs.nixlore.dev>
In-Reply-To: <555032.patch.215e0e5b7a66@nixpkgs.nixlore.dev>
References: <555032@nixpkgs.nixlore.dev> <555032.patch.215e0e5b7a66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555032#discussion_r3836719270
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-areca/package.nix b/pkgs/by-name/fc/fcitx5-areca/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "fcitx5-areca";
> +  version = "4.0.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "xhkzeroone";
> +    repo = "ArecaIME";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
