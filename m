From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: 2.8.5 -> 2.8.11, add completion, adopt
Date: Fri, 22 Aug 2025 21:01:42 +0000
Message-ID: <435943.c3215649524@nixpkgs.nixlore.dev>
In-Reply-To: <435943@nixpkgs.nixlore.dev>
References: <435943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435943#issuecomment-3215649524
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Invoiceplane log:

```
 invoiceplane-composer-vendor> Generating optimized autoload files
invoiceplane-composer-vendor> Finished composerVendorBuildHook
invoiceplane-composer-vendor> Running phase: checkPhase
invoiceplane-composer-vendor> Executing composerVendorCheckHook
invoiceplane-composer-vendor> 
invoiceplane-composer-vendor> ERROR: composer files validation failed
invoiceplane-composer-vendor> 
invoiceplane-composer-vendor> The validation of the composer.json failed.
invoiceplane-composer-vendor> Make sure that the file composer.json is valid.
invoiceplane-composer-vendor> 
invoiceplane-composer-vendor> To address the issue efficiently, follow one of these steps:
invoiceplane-composer-vendor>   1. File an issue in the project's issue tracker with detailed information, and apply any available remote patches as a temporary solution (with fetchpatch).
invoiceplane-composer-vendor>   2. If an immediate fix is needed or if reporting upstream isn't suitable, develop a temporary local patch.
invoiceplane-composer-vendor> 
invoiceplane-composer-vendor> 
invoiceplane-composer-vendor> This check is blocking, set the attribute composerStrictValidation to false to make it not blocking.
invoiceplane-composer-vendor> 
kimai> Finished composerInstallInstallHook
kimai> Running phase: fixupPhase
kimai> shrinking RPATHs of ELF executables and libraries in /nix/store/www104ih6plv4zmvd9y30amlbqa9cnmy-kimai-2.38.0
error: Cannot build '/nix/store/73z288hvrvinp13a96nvrci972m7a7fz-invoiceplane-composer-vendor-1.6.3.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/f86xhdm21bd2g27yn6jfl88crrj6qqjc-invoiceplane-composer-vendor-1.6.3
       Last 25 log lines:
       >   - Installing phpmailer/phpmailer (v6.10.0): Extracting archive
       >   - Installing setasign/fpdf (1.8.6): Extracting archive
       >   - Installing smhg/sepa-qr-data (v1.2.0): Extracting archive
       >   - Installing stripe/stripe-php (v14.10.0): Extracting archive
       >   - Installing symfony/polyfill-php80 (v1.32.0): Extracting archive
       >   - Installing phpoption/phpoption (1.9.3): Extracting archive
       >   - Installing graham-campbell/result-type (v1.1.3): Extracting archive
       >   - Installing vlucas/phpdotenv (v5.6.2): Extracting archive
       > Generating optimized autoload files
       > Finished composerVendorBuildHook
       > Running phase: checkPhase
       > Executing composerVendorCheckHook
       >
       > ERROR: composer files validation failed
       >
       > The validation of the composer.json failed.
       > Make sure that the file composer.json is valid.
       >
       > To address the issue efficiently, follow one of these steps:
       >   1. File an issue in the project's issue tracker with detailed information, and apply any available remote patches as a temporary solution (with fetchpatch).
       >   2. If an immediate fix is needed or if reporting upstream isn't suitable, develop a temporary local patch.
       >
       >
       > This check is blocking, set the attribute composerStrictValidation to false to make it not blocking.
       >
```
