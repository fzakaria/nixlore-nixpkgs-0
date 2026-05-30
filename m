From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixpeek: init at 0.1.0
Date: Sat, 30 May 2026 14:54:14 +0000
Message-ID: <525885.rc3328898053@nixpkgs.nixlore.dev>
In-Reply-To: <525885.patch.fe2f207f7f3d@nixpkgs.nixlore.dev>
References: <525885@nixpkgs.nixlore.dev> <525885.patch.fe2f207f7f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525885#discussion_r3328898053
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixpeek/package.nix b/pkgs/by-name/ni/nixpeek/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +buildGoModule {
> +  pname = "nixpeek";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "voidhartt";
> +    repo = "NixPeek";
> +    rev = "v0.1.0";

```suggestion
    tag = "v${finalAttrs.version}";
```
