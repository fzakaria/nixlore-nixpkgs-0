From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numa: init at 0.20.0
Date: Fri, 29 May 2026 20:40:21 +0000
Message-ID: <521375.rc3326813059@nixpkgs.nixlore.dev>
In-Reply-To: <521375.patch.1b6536710850@nixpkgs.nixlore.dev>
References: <521375@nixpkgs.nixlore.dev> <521375.patch.1b6536710850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521375#discussion_r3326813059
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/numa/package.nix b/pkgs/by-name/nu/numa/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  version = "0.19.0";
> +  gitHash = "sha256-T10bHFhGc9NlH/EWhx7LKAXpmAV8SizY5g9rh0ykMt0=";
> +  cargoHash = "sha256-szHFJCyX3CgIdTARRmC9+TAmbnuYgUbtP/kI7yu1rAo=";
> +
> +  src = fetchFromGitHub {
> +    owner = "razvandimescu";
> +    repo = pname;
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
