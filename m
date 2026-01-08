From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anonymine: init at 0.5.5 (6b364066)
Date: Thu, 08 Jan 2026 22:23:03 +0000
Message-ID: <477918.rc2674109192@nixpkgs.nixlore.dev>
In-Reply-To: <477918.patch.e0b5358e6287@nixpkgs.nixlore.dev>
References: <477918@nixpkgs.nixlore.dev> <477918.patch.e0b5358e6287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477918#discussion_r2674109192
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anonymine/package.nix b/pkgs/by-name/an/anonymine/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "anonymine";
> +  version = "0.5.5";
> +
> +  src = fetchFromGitLab {
> +    owner = "oskog97";
> +    repo = "anonymine";
> +    rev = "6b3640662eb17c9060e49a38a584271c53461b57";

```suggestion
    tag = finalAttrs.version
```
