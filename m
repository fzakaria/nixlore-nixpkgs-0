From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Revpdf editor
Date: Sun, 12 Jul 2026 13:07:33 +0000
Message-ID: <511238.rc3566356442@nixpkgs.nixlore.dev>
In-Reply-To: <511238.patch.46f5b009fe60@nixpkgs.nixlore.dev>
References: <511238@nixpkgs.nixlore.dev> <511238.patch.46f5b009fe60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511238#discussion_r3566356442
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/revpdf-editor/package.nix b/pkgs/by-name/re/revpdf-editor/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  lib,
> +  appimageTools,
> +  fetchurl,
> +}:
> +
> +(appimageTools.wrapType2 {
> +  pname = "revpdf-editor";
> +  version = "1.0";

```suggestion
  version = "4.6.5";
```
per https://github.com/Pawandeep-prog/revpdf-release/releases/tag/v4.6.5
