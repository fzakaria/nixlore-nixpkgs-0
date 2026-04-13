From: "yuzeguitarist" <yuzeguitarist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deck-app: init at 1.4.5
Date: Mon, 13 Apr 2026 03:45:43 +0000
Message-ID: <505988.rc3070766164@nixpkgs.nixlore.dev>
In-Reply-To: <505988.patch.52af425964c6@nixpkgs.nixlore.dev>
References: <505988@nixpkgs.nixlore.dev> <505988.patch.52af425964c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505988#discussion_r3070766164
X-GitHub-Login: yuzeguitarist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deck-app/package.nix b/pkgs/by-name/de/deck-app/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  fetchurl,
> +  undmg,
> +  nix-update-script,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "deck-app";
> +  version = "1.4.0";

```suggestion
  version = "1.4.1";
```
