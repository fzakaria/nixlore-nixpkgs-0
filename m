From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-migrate: init at 1.0.7; stalwart-migrate-enterprise: init at 1.0.7
Date: Tue, 10 Nov 2026 00:44:58 +0000
Message-ID: <579319.rc4519759302@nixpkgs.nixlore.dev>
In-Reply-To: <579319.rc4519726801@nixpkgs.nixlore.dev>
References: <579319@nixpkgs.nixlore.dev> <579319.rc4519726801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579319#discussion_r4519759302
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-migrate/package.nix b/pkgs/by-name/st/stalwart-migrate/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +  ];
> +
> +  doInstallCheck = true;
> +
> +  passthru = {
> +    tests = {
> +      "build-with-tests" = stalwart-migrate.override {
> +        inherit withEnterprise;

```
       error: attribute 'override' missing
       at /Users/darren/Developer/oss/gh/debtquity/nixpkgs/.worktree/stalwart-migrate-init/pkgs/by-name/st/stalwart-migrate/package.nix:84:28:
           83|     tests = {
           84|       "build-with-tests" = finalAttrs.finalPackage.override {
             |                            ^
           85|         inherit withEnterprise;
```
