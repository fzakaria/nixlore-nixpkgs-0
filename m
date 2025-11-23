From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cronopete: init at 4.18.0
Date: Sun, 23 Nov 2025 17:28:57 +0000
Message-ID: <464297.rc2554218552@nixpkgs.nixlore.dev>
In-Reply-To: <464297.patch.04a9e2a2d623@nixpkgs.nixlore.dev>
References: <464297@nixpkgs.nixlore.dev> <464297.patch.04a9e2a2d623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464297#discussion_r2554218552
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cronopete/package.nix b/pkgs/by-name/cr/cronopete/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "cronopete";
> +  version = "4.18.0";
> +
> +  src = fetchFromGitLab {
> +    owner = "rastersoft";
> +    repo = "cronopete";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
