From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwin: init at 0.6.6
Date: Tue, 15 Jul 2025 06:08:52 +0000
Message-ID: <425230.rc2206484112@nixpkgs.nixlore.dev>
In-Reply-To: <425230.patch.bcd2b58758c7@nixpkgs.nixlore.dev>
References: <425230@nixpkgs.nixlore.dev> <425230.patch.bcd2b58758c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425230#discussion_r2206484112
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xw/xwin/package.nix b/pkgs/by-name/xw/xwin/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  repo = "xwin";
> +in
> +rustPlatform.buildRustPackage rec {
> +  pname = "xwin";
> +  version = "0.6.6";
> +
> +  src = fetchFromGitHub {
> +    inherit owner repo;

```suggestion
    owner = "Jake-Shadle";
    repo = "xwin";
```
