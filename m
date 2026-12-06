From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] localstack: 4.13.0 -> 2026.8.2
Date: Sun, 06 Dec 2026 22:30:25 +0000
Message-ID: <582741.rc4819198173@nixpkgs.nixlore.dev>
In-Reply-To: <582741.patch.c904a114cd94@nixpkgs.nixlore.dev>
References: <582741@nixpkgs.nixlore.dev> <582741.patch.c904a114cd94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582741#discussion_r4819198173
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/localstack/package.nix b/pkgs/by-name/lo/localstack/package.nix
> @@ -1,52 +1,51 @@
> [...]
> -  src = fetchFromGitHub {
> -    owner = "localstack";
> -    repo = "localstack";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-vagQ2+eG93ns+E9HT/aDWlDn9jhhIyE7PxBXedsgyH0=";
> +  src = fetchPypi {
> +    pname = finalAttrs.pname;
> +    version = finalAttrs.version;

```suggestion
    inherit (finalAttrs) pname version;
```
