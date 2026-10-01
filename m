From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boundary-desktop: init at 2.6.3
Date: Thu, 01 Oct 2026 03:34:38 +0000
Message-ID: <568712.rc4151576884@nixpkgs.nixlore.dev>
In-Reply-To: <568712.patch.8975977bc873@nixpkgs.nixlore.dev>
References: <568712@nixpkgs.nixlore.dev> <568712.patch.8975977bc873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568712#discussion_r4151576884
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boundary-desktop/package.nix b/pkgs/by-name/bo/boundary-desktop/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  src = fetchurl {
> +    url = "https://releases.hashicorp.com/boundary-desktop/${finalAttrs.version}/boundary-desktop_${finalAttrs.version}_amd64.deb";
> +    hash = "sha256-605b5N8FiRhALxHsfWIokLNLKowydlyl4MGmXl9Bt4A=";
> +  };
> +
> +  nativeBuildInputs = [

```
nativeBuildInputs = [
  autoPatchelfHook
  makeShellWrapper
  wrapGAppsHook3
  dpkg
  addDriverRunpath
  ];
```
