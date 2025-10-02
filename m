From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redland-wayland: init at 0.1.0
Date: Thu, 02 Oct 2025 04:33:32 +0000
Message-ID: <447349.rc2396775800@nixpkgs.nixlore.dev>
In-Reply-To: <447349.patch.983ae777414d@nixpkgs.nixlore.dev>
References: <447349@nixpkgs.nixlore.dev> <447349.patch.983ae777414d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447349#discussion_r2396775800
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redland-wayland/package.nix b/pkgs/by-name/re/redland-wayland/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "redland-wayland";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "domenkozar";
> +    repo = "redland";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
