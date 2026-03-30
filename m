From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] euro-office-documentserver: init at 9.3.7-1
Date: Mon, 30 Mar 2026 21:27:29 +0000
Message-ID: <504934.rc3012287703@nixpkgs.nixlore.dev>
In-Reply-To: <504934.patch.10b7e08b1530@nixpkgs.nixlore.dev>
References: <504934@nixpkgs.nixlore.dev> <504934.patch.10b7e08b1530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504934#discussion_r3012287703
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/euro-office-documentserver/package.nix b/pkgs/by-name/eu/euro-office-documentserver/package.nix
> @@ -0,0 +1,235 @@
> [...]
> +    passthru = {
> +      inherit
> +        x2t-with-fonts-and-themes
> +        common
> +        docservice
> +        fileconverter
> +        ;
> +      tests.onlyoffice = nixosTests.onlyoffice.passthru.override { package = euro-office-documentserver; };

```suggestion
      tests.onlyoffice = nixosTests.onlyoffice.passthru.override {
        package = euro-office-documentserver;
      };
```
see formatter
