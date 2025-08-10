From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Sun, 10 Aug 2025 20:54:46 +0000
Message-ID: <432529.rc2265436896@nixpkgs.nixlore.dev>
In-Reply-To: <432529.patch.fa1c5161517f@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev> <432529.patch.fa1c5161517f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#discussion_r2265436896
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/contracts/fileBackup.nix b/nixos/modules/contracts/fileBackup.nix
> @@ -0,0 +1,212 @@
> [...]
> +let
> +  inherit (lib) mkOption;
> +  inherit (lib.types) str path nonEmptyListOf listOf submodule;
> +in
> +{
> +  contracts.fileBackup = {
> +    meta = {
> +      maitainers = [ lib.maintainers.ibizaman ];

```suggestion
      maintainers = [ lib.maintainers.ibizaman ];
```

Odd. Isn't this checked / tested?
