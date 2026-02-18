From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nyrna: init at v2.26.0
Date: Wed, 18 Feb 2026 16:36:56 +0000
Message-ID: <491786.rc2823306153@nixpkgs.nixlore.dev>
In-Reply-To: <491786.patch.c6741eacf80e@nixpkgs.nixlore.dev>
References: <491786@nixpkgs.nixlore.dev> <491786.patch.c6741eacf80e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491786#discussion_r2823306153
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ny/nyrna/package.nix b/pkgs/by-name/ny/nyrna/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  fetchFromGitHub,
> +  keybinder3,
> +  libayatana-appindicator,
> +}:
> +
> +flutter335.buildFlutterApplication {
> +  pname = "nyrna";
> +  version = "v2.25.0";

```suggestion
  version = "2.25.0";
```
must begin with a number
