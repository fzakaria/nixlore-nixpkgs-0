From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vitejs: init at 7.3.1
Date: Sat, 07 Mar 2026 23:24:21 +0000
Message-ID: <497170.rc2900789374@nixpkgs.nixlore.dev>
In-Reply-To: <497170.patch.78d85b72c5d3@nixpkgs.nixlore.dev>
References: <497170@nixpkgs.nixlore.dev> <497170.patch.78d85b72c5d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497170#discussion_r2900789374
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vitejs/package.nix b/pkgs/by-name/vi/vitejs/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "vitejs";
> +  version = "7.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "vitejs";
> +    repo = "vite";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
