From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-smart-release: init at 0.21.8
Date: Fri, 14 Nov 2025 08:18:21 +0000
Message-ID: <461485.rc2526392155@nixpkgs.nixlore.dev>
In-Reply-To: <461485.patch.b929862fa034@nixpkgs.nixlore.dev>
References: <461485@nixpkgs.nixlore.dev> <461485.patch.b929862fa034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461485#discussion_r2526392155
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-smart-release/package.nix b/pkgs/by-name/ca/cargo-smart-release/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "cargo-smart-release";
> +  version = "0.21.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "GitoxideLabs";
> +    repo = "cargo-smart-release";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
