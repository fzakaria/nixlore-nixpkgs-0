From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openclaw: 2026.5.7 -> 2026.5.12
Date: Sun, 17 May 2026 17:15:01 +0000
Message-ID: <521248.rc3255122664@nixpkgs.nixlore.dev>
In-Reply-To: <521248.patch.bd3d40429589@nixpkgs.nixlore.dev>
References: <521248@nixpkgs.nixlore.dev> <521248.patch.bd3d40429589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521248#discussion_r3255122664
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openclaw/package.nix b/pkgs/by-name/op/openclaw/package.nix
> @@ -21,14 +21,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      owner = "openclaw";
>      repo = "openclaw";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-ICkq6YfMJVvRC93sM+7/q2JI82wUhjaYAI3pRzmTHYc=";
> +    hash = "sha256-URuoljISNcDLuWUwOpZoFjPNVOmbThC9r00uShPR4Co=";

These hashes appear to be out of date. 

Got this from my GHA Review:

```
openclaw-pnpm-deps> fixupPhase completed in 1 minutes 22 seconds
error: hash mismatch in fixed-output derivation '/nix/store/236rpba2qqy66h0qq41i7s3c3kfyq9bn-openclaw-pnpm-deps.drv':
         specified: sha256-Uh1FZBNRhvnYOMx9EFJp5IRrnuXjdq1MIW0fi0GIGEA=
            got:    sha256-P18ww71189kwtILTX/DIq1TQwNcZZHT0ceoUnpaGXUM=
```
