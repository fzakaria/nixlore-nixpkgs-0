From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packsquash: init at 0.4.1
Date: Mon, 27 Jul 2026 22:59:19 +0000
Message-ID: <546046.rc3661504455@nixpkgs.nixlore.dev>
In-Reply-To: <546046.patch.0a4d5d7dff1b@nixpkgs.nixlore.dev>
References: <546046@nixpkgs.nixlore.dev> <546046.patch.0a4d5d7dff1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546046#discussion_r3661504455
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packsquash/package.nix b/pkgs/by-name/pa/packsquash/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  version = "0.4.1";
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    repo = "PackSquash";
> +    owner = "ComunidadAylas";
> +    hash = "sha256-c2nVG9qjla3E5O5oD57+KxYh21Iu+fL1LFNC+rw6QR0=";
> +    tag = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
    hash = "sha256-c2nVG9qjla3E5O5oD57+KxYh21Iu+fL1LFNC+rw6QR0=";
```
