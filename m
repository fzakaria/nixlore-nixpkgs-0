From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Mon, 06 Apr 2026 16:48:46 +0000
Message-ID: <494870.rc3040539788@nixpkgs.nixlore.dev>
In-Reply-To: <494870.patch.d57caca38335@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.patch.d57caca38335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3040539788
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/default.nix b/nixos/modules/services/backup/kopia/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    ./snapshot-service.nix
> +    ./web-service.nix
> +  ];
> +
> +  options.services.kopia.package = lib.mkPackageOption pkgs "kopia" { };
> +
> +  options.services.kopia.backups = lib.mkOption {
> +    description = ''

```suggestion
  options = {
    services.kopia = {
      package = lib.mkPackageOption pkgs "kopia" { };

       backups = lib.mkOption {
         description = ''
```
