From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Revpdf editor
Date: Sun, 12 Jul 2026 13:08:39 +0000
Message-ID: <511238.rc3566357942@nixpkgs.nixlore.dev>
In-Reply-To: <511238.patch.46f5b009fe60@nixpkgs.nixlore.dev>
References: <511238@nixpkgs.nixlore.dev> <511238.patch.46f5b009fe60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511238#discussion_r3566357942
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/revpdf-editor/package.nix b/pkgs/by-name/re/revpdf-editor/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +}:
> +
> +(appimageTools.wrapType2 {
> +  pname = "revpdf-editor";
> +  version = "1.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/Pawandeep-prog/revpdf-release/raw/refs/heads/main/linux/revpdf_editor-x86_64.AppImage";

```suggestion
    url = "https://github.com/Pawandeep-prog/revpdf-release/releases/download/v${version}/revpdf_editor-x86_64.AppImage";
```
The previous URL did not contain the version, so was not suitable anyway.
