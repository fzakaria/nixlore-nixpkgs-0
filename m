From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emhash: init at 1.0.1
Date: Fri, 12 Sep 2025 19:04:11 +0000
Message-ID: <442356.rc2345183854@nixpkgs.nixlore.dev>
In-Reply-To: <442356.patch.2cd2faedd883@nixpkgs.nixlore.dev>
References: <442356@nixpkgs.nixlore.dev> <442356.patch.2cd2faedd883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442356#discussion_r2345183854
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emhash/package.nix b/pkgs/by-name/em/emhash/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "emhash";
> +  version = "1.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "ktprime";
> +    repo = "emhash";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
