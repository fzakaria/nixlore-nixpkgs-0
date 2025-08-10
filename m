From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Sun, 10 Aug 2025 21:04:39 +0000
Message-ID: <432529.rc2265440067@nixpkgs.nixlore.dev>
In-Reply-To: <432529.patch.972d1c9898a6@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev> <432529.patch.972d1c9898a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#discussion_r2265440067
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/contracts/secret.nix b/nixos/modules/contracts/secret.nix
> @@ -0,0 +1,123 @@
> [...]
> +in
> +{
> +  contracts.secret = {
> +    meta = {
> +      maitainers = [ lib.maintainers.ibizaman ];
> +      description = ''
> +        Secret contract where a consumer requests a secret
> +        and a provider provides it at runtime at a given file path.

```suggestion
        and a provider determines statically the file path where the secret will be provided at runtime.
```
More accurate, but please double check
