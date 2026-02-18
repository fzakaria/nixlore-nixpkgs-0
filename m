From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustfetch: init at 0.2.0
Date: Wed, 18 Feb 2026 20:07:00 +0000
Message-ID: <491498.rc2824227222@nixpkgs.nixlore.dev>
In-Reply-To: <491498.patch.390455cdecac@nixpkgs.nixlore.dev>
References: <491498@nixpkgs.nixlore.dev> <491498.patch.390455cdecac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491498#discussion_r2824227222
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustfetch/package.nix b/pkgs/by-name/ru/rustfetch/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  pname = "rustfetch";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "lemuray";
> +    repo = "rustfetch";
> +    tag = "v$finalAttrs.version}";
> +    hash = "sha256-gyWnahj1A+iXUQlQ1O1H1u7K5euYQOld9qWm99Vjaeg=";

```suggestion
    hash = "sha256-iGcxDKl36kbEi+OiH4gB2+HxP37bpqAMZguIXDzq3Jw=";
```
You can get this by using `nix-prefetch-git https://github.com/lemuray/rustfetch --rev v0.2.0`
