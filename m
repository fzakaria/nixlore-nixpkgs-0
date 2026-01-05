From: "puiyq" <puiyq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-lsp: init at 0.253.10629
Date: Mon, 05 Jan 2026 22:09:54 +0000
Message-ID: <435169.rc2662942959@nixpkgs.nixlore.dev>
In-Reply-To: <435169.patch.8713d58358e2@nixpkgs.nixlore.dev>
References: <435169@nixpkgs.nixlore.dev> <435169.patch.8713d58358e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435169#discussion_r2662942959
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kotlin-lsp/package.nix b/pkgs/by-name/ko/kotlin-lsp/package.nix
> @@ -0,0 +1,65 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchzip,
> +}:

```suggestion
{
  lib,
  stdenv,
  fetchzip,
  autoPatchelfHook,
  wayland,
  libgcc,
  libx11,
  libxi,
  freetype,
  alsa-lib,
  libxrender,
  libxtst,
  zlib,
}:
```
