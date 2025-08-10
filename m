From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Sun, 10 Aug 2025 21:02:49 +0000
Message-ID: <432529.rc2265439603@nixpkgs.nixlore.dev>
In-Reply-To: <432529.patch.972d1c9898a6@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev> <432529.patch.972d1c9898a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#discussion_r2265439603
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/contracts/secret.nix b/nixos/modules/contracts/secret.nix
> @@ -0,0 +1,123 @@
> [...]
> +  inherit (lib.types) str path;
> +in
> +{
> +  contracts.secret = {
> +    meta = {
> +      maitainers = [ lib.maintainers.ibizaman ];
> +      description = ''
> +        Secret contract where a consumer requests a secret

> Secret contract

Ok :see_no_evil: 

```suggestion
        Contract for secrets handling where a consumer requests a secret
```
