From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add packages for Nunito and Nunito Sans fonts
Date: Sat, 07 Feb 2026 17:51:25 +0000
Message-ID: <488020.rc2777853901@nixpkgs.nixlore.dev>
In-Reply-To: <488020.patch.66f621bd07af@nixpkgs.nixlore.dev>
References: <488020@nixpkgs.nixlore.dev> <488020.patch.66f621bd07af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488020#discussion_r2777853901
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nunito-sans/package.nix b/pkgs/by-name/nu/nunito-sans/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "nunito-sans";
> +  version = "2023-03-31";

```suggestion
  version = "0-unstable-2023-03-31";
```
