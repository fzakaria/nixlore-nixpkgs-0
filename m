From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libssc: init at 0.2.2
Date: Tue, 25 Nov 2025 15:52:22 +0000
Message-ID: <462230.rc2560525662@nixpkgs.nixlore.dev>
In-Reply-To: <462230.patch.cda4f9a126c2@nixpkgs.nixlore.dev>
References: <462230@nixpkgs.nixlore.dev> <462230.patch.cda4f9a126c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462230#discussion_r2560525662
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libssc/package.nix b/pkgs/by-name/li/libssc/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "DylanVanAssche";
> +    repo = "libssc";
> +    tag = "v${version}";
> +    hash = "sha256-vc3phLAURKXAVD/o4uiGkBtJ3wsbLEfkwygMltEhqug=";
> +    fetchSubmodules = false;

```suggestion
```
that's the default
