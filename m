From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kwin-better-blur-dx: init at 2.0.0
Date: Sat, 20 Dec 2025 01:28:48 +0000
Message-ID: <472520.rc2636675591@nixpkgs.nixlore.dev>
In-Reply-To: <472520.patch.3beedc465382@nixpkgs.nixlore.dev>
References: <472520@nixpkgs.nixlore.dev> <472520.patch.3beedc465382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472520#discussion_r2636675591
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/kwin-better-blur-dx/default.nix b/pkgs/kde/third-party/kwin-better-blur-dx/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = if withKwinX11 then "kwin-better-blur-dx-x11" else "kwin-better-blur-dx";
> +  version = "2.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "xarblu";
> +    repo = "kwin-effects-better-blur-dx";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
