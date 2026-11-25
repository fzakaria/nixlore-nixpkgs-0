From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcommander: init at 6.1.0
Date: Wed, 25 Nov 2026 01:17:06 +0000
Message-ID: <574321.rc4688865136@nixpkgs.nixlore.dev>
In-Reply-To: <574321.patch.ccd0090dabd1@nixpkgs.nixlore.dev>
References: <574321@nixpkgs.nixlore.dev> <574321.patch.ccd0090dabd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574321#discussion_r4688865136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcommander/package.nix b/pkgs/by-name/mc/mcommander/package.nix
> @@ -32,6 +32,10 @@ stdenv.mkDerivation (finalAttrs: {
>    pname = "mcommander";
>    version = "6.1.0";
>  
> +  # New packages must opt in (nixpkgs-vet NPV-164 / NPV-166):

```suggestion
```
