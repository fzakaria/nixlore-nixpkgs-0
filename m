From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resterm: init at 0.7.0
Date: Sun, 09 Nov 2025 15:17:05 +0000
Message-ID: <460074.rc2508115878@nixpkgs.nixlore.dev>
In-Reply-To: <460074.patch.3908ef397430@nixpkgs.nixlore.dev>
References: <460074@nixpkgs.nixlore.dev> <460074.patch.3908ef397430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460074#discussion_r2508115878
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resterm/package.nix b/pkgs/by-name/re/resterm/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "resterm";
> +  version = "0.7.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "unkn0wn-root";
> +    repo = "resterm";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
