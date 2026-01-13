From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e-invoice-eu: init at 2.2.0
Date: Tue, 13 Jan 2026 13:40:46 +0000
Message-ID: <479659.rc2686481031@nixpkgs.nixlore.dev>
In-Reply-To: <479659.patch.3f4812c6f057@nixpkgs.nixlore.dev>
References: <479659@nixpkgs.nixlore.dev> <479659.patch.3f4812c6f057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479659#discussion_r2686481031
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e-/e-invoice-eu/package.nix b/pkgs/by-name/e-/e-invoice-eu/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  meta = {
> +    description = "Generate e-invoices conforming to EN16931 (Factur-X/ZUGFeRD, UBL, CII, XRechnung aka X-Rechnung) from LibreOffice Calc/Excel data or JSON";
> +    mainProgram = "e-invoice-eu";
> +    homepage = "https://github.com/gflohr/e-invoice-eu";
> +    changelog = "https://github.com/gflohr/e-invoice-eu/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.wtfpl;
> +    maintainers = with lib.maintainers; [ derdennisop ];
> +    inherit (nodejs-slim.meta) platforms;

```suggestion
    inherit (nodejs.meta) platforms;
```
