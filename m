From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml: 1.2026.3 -> 1.2026.6, build from source
Date: Wed, 01 Jul 2026 14:54:57 +0000
Message-ID: <534611.rc3506917504@nixpkgs.nixlore.dev>
In-Reply-To: <534611.patch.6aa7ffd9fc8c@nixpkgs.nixlore.dev>
References: <534611@nixpkgs.nixlore.dev> <534611.patch.6aa7ffd9fc8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534611#discussion_r3506917504
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plantuml/package.nix b/pkgs/by-name/pl/plantuml/package.nix
> @@ -1,54 +1,122 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://github.com/plantuml/plantuml/releases/download/v${finalAttrs.version}/plantuml-pdf-${finalAttrs.version}.jar";
> -    hash = "sha256-ElMmvC2H8NRYwcEY5oIqo7fsiKAJBZDNqRFXOv2o5IE=";
> +  src = fetchFromGitHub {
> +    owner = "plantuml";
> +    repo = "plantuml";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
