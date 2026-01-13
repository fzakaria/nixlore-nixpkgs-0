From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e-invoice-eu: init at 2.2.0
Date: Tue, 13 Jan 2026 16:51:26 +0000
Message-ID: <479659.rc2687255588@nixpkgs.nixlore.dev>
In-Reply-To: <479659.patch.3f4812c6f057@nixpkgs.nixlore.dev>
References: <479659@nixpkgs.nixlore.dev> <479659.patch.3f4812c6f057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479659#discussion_r2687255588
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e-/e-invoice-eu/package.nix b/pkgs/by-name/e-/e-invoice-eu/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Generate e-invoices conforming to EN16931 (Factur-X/ZUGFeRD, UBL, CII, XRechnung aka X-Rechnung) from LibreOffice Calc/Excel data or JSON";
> +    mainProgram = "e-invoice-eu";
> +    homepage = "https://github.com/gflohr/e-invoice-eu";
> +    changelog = "https://github.com/gflohr/e-invoice-eu/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/gflohr/e-invoice-eu/releases/tag/${finalAttrs.src.tag}";
```
but this currently doesn't make any sense
