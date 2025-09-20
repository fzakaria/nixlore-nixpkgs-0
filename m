From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openapi2proto: init at 0.2.2
Date: Sat, 20 Sep 2025 05:32:19 +0000
Message-ID: <444462.rc2365334771@nixpkgs.nixlore.dev>
In-Reply-To: <444462.patch.bc44bd736927@nixpkgs.nixlore.dev>
References: <444462@nixpkgs.nixlore.dev> <444462.patch.bc44bd736927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444462#discussion_r2365334771
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openapi2proto/package.nix b/pkgs/by-name/op/openapi2proto/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "openapi2proto";
> +  version = "0.2.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "NYTimes";
> +    repo = "openapi2proto";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
