From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modsecurity_standalone: 2.9.12 -> 2.9.15, use Lua 5.5
Date: Wed, 07 Oct 2026 17:45:00 +0000
Message-ID: <571363.rc4210090886@nixpkgs.nixlore.dev>
In-Reply-To: <571363.patch.da036d986d2c@nixpkgs.nixlore.dev>
References: <571363@nixpkgs.nixlore.dev> <571363.patch.da036d986d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571363#discussion_r4210090886
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modsecurity_standalone/package.nix b/pkgs/by-name/mo/modsecurity_standalone/package.nix
> @@ -11,25 +11,26 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "owasp-modsecurity";
>      repo = "modsecurity";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-scMOiu8oI3+VcXe05gLNQ8ILmnP4iwls8ZZ9r+3ei5Y=";
> +    hash = "sha256-gxR4OpY0Z9X0o0Bt3Oq921x1djxIUSCCwdXxI2CmhoM=";
> +    fetchSubmodules = true;

```suggestion
    fetchSubmodules = true;
    hash = "sha256-gxR4OpY0Z9X0o0Bt3Oq921x1djxIUSCCwdXxI2CmhoM=";
```
turbo nit
