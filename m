From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dealii: init at 9.7.1
Date: Sat, 14 Feb 2026 17:34:52 +0000
Message-ID: <490423.rc2807714598@nixpkgs.nixlore.dev>
In-Reply-To: <490423.patch.5554b6d09006@nixpkgs.nixlore.dev>
References: <490423@nixpkgs.nixlore.dev> <490423.patch.5554b6d09006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490423#discussion_r2807714598
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dealii/package.nix b/pkgs/by-name/de/dealii/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "dealii";
> +  version = "9.7.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "dealii";
> +    repo = "dealii";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
