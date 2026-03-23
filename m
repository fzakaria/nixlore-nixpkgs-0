From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stirling-pdf.services.default: init modular service
Date: Mon, 23 Mar 2026 07:11:10 +0000
Message-ID: <502210.rc2973260959@nixpkgs.nixlore.dev>
In-Reply-To: <502210.patch.602b7e820e3a@nixpkgs.nixlore.dev>
References: <502210@nixpkgs.nixlore.dev> <502210.patch.602b7e820e3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502210#discussion_r2973260959
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stirling-pdf/service.nix b/pkgs/by-name/st/stirling-pdf/service.nix
> @@ -0,0 +1,213 @@
> [...]
> +              ocrmypdf
> +              poppler-utils
> +              unoserver
> +              pngquant
> +              tesseract
> +              (python3.withPackages (
> +                p: with p; [
> +                  weasyprint

I see several warnings in the logs

```
WeasyPrint version could not be determined (weasyprint --version)
...
Missing dependency rar
Missing dependency ffmpeg
Missing dependency ebook-convert
...
Python command '/opt/venv/bin/python3' not found; Python CFF conversion disabled
FontForge command 'fontforge' not found; FontForge CFF conversion disabled
```
