From: "puiyq" <puiyq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gslapper: init at 1.5.4
Date: Wed, 11 Nov 2026 16:07:56 +0000
Message-ID: <581000.rc4540238679@nixpkgs.nixlore.dev>
In-Reply-To: <581000.patch.98e1eb94057d@nixpkgs.nixlore.dev>
References: <581000@nixpkgs.nixlore.dev> <581000.patch.98e1eb94057d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581000#discussion_r4540238679
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gs/gslapper/package.nix b/pkgs/by-name/gs/gslapper/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  strictDeps = true;
> +  doCheck = true;
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkg-config
> +    procps

```suggestion
```
