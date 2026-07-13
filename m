From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty-bin: init at 0.47.4
Date: Mon, 13 Jul 2026 01:01:53 +0000
Message-ID: <539710.rc3567516302@nixpkgs.nixlore.dev>
In-Reply-To: <539710.patch.542f97ad56b8@nixpkgs.nixlore.dev>
References: <539710@nixpkgs.nixlore.dev> <539710.patch.542f97ad56b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539710#discussion_r3567516302
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kitty-bin/package.nix b/pkgs/by-name/ki/kitty-bin/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  _7zz,
> +  nix-update-script,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "kitty-bin";
> +  version = "0.47.4";
> +

```suggestion

  __structuredAttrs = true;
  strictDeps = true;

```
