From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k2pdfopt: init at 2.55 (again/fix build)
Date: Fri, 06 Mar 2026 19:22:26 +0000
Message-ID: <487457.rc2897455491@nixpkgs.nixlore.dev>
In-Reply-To: <487457.patch.5dca0b790fb6@nixpkgs.nixlore.dev>
References: <487457@nixpkgs.nixlore.dev> <487457.patch.5dca0b790fb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487457#discussion_r2897455491
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/k2/k2pdfopt/package.nix b/pkgs/by-name/k2/k2pdfopt/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    changelog = "https://www.willus.com/k2pdfopt/k2pdfopt_version.txt";
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [
> +      # bosu
> +      raskin
> +    ];
> +  };

```suggestion
  meta = {
    description = "Optimizes PDF/DJVU files for mobile e-readers (e.g. the Kindle) and smartphones";
    homepage = "http://www.willus.com/k2pdfopt";
    changelog = "https://www.willus.com/k2pdfopt/k2pdfopt_version.txt";
    license = lib.licenses.gpl3;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [
      # bosu
      raskin
    ];
  };
```
