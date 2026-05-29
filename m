From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vinz: init at 1.0.0
Date: Fri, 29 May 2026 20:25:23 +0000
Message-ID: <524929.rc3326745439@nixpkgs.nixlore.dev>
In-Reply-To: <524929.patch.fe6a55fb7afe@nixpkgs.nixlore.dev>
References: <524929@nixpkgs.nixlore.dev> <524929.patch.fe6a55fb7afe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524929#discussion_r3326745439
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vinz/package.nix b/pkgs/by-name/vi/vinz/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  makeWrapper,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "vinz";
> +  version = "2026-04-25";

```suggestion
  version = "0-unstable-2026-04-25";
```
don't forget to adjust PR title and commit message
