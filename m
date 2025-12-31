From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockrtui: init at 0.1.3
Date: Wed, 31 Dec 2025 00:09:38 +0000
Message-ID: <473897.rc2654339510@nixpkgs.nixlore.dev>
In-Reply-To: <473897.patch.99718f89ab28@nixpkgs.nixlore.dev>
References: <473897@nixpkgs.nixlore.dev> <473897.patch.99718f89ab28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473897#discussion_r2654339510
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dockrtui/package.nix b/pkgs/by-name/do/dockrtui/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "dockrtui";
> +  version = "0.1.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "LuuNa-JD";
> +    repo = "dockrtui";
> +    rev = "v${version}";

This becomes:
```suggestion
    rev = "v${finalAttrs.version}";
```
