From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add packages for Nunito and Nunito Sans fonts
Date: Sat, 07 Feb 2026 17:52:04 +0000
Message-ID: <488020.rc2777854813@nixpkgs.nixlore.dev>
In-Reply-To: <488020.patch.9db0a083048f@nixpkgs.nixlore.dev>
References: <488020@nixpkgs.nixlore.dev> <488020.patch.9db0a083048f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488020#discussion_r2777854813
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nunito/package.nix b/pkgs/by-name/nu/nunito/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "nunito";
> +  version = "2025-02-26";

```suggestion
  version = "0-unstable-2025-02-26";
```
