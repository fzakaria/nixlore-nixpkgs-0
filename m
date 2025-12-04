From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprproxlock: init at 0.1.1
Date: Thu, 04 Dec 2025 23:36:14 +0000
Message-ID: <464260.rc2590942180@nixpkgs.nixlore.dev>
In-Reply-To: <464260.patch.1ccac2805fa1@nixpkgs.nixlore.dev>
References: <464260@nixpkgs.nixlore.dev> <464260.patch.1ccac2805fa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464260#discussion_r2590942180
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprproxlock/package.nix b/pkgs/by-name/hy/hyprproxlock/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "hyprproxlock";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "Da4ndo";
> +    repo = "hyprproxlock";
> +    tag = "${version}";

```suggestion
    tag = finalAttrs.version;
```
