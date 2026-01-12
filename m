From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fdroidserver: 2.4.3 -> 2.4.3-unstable-2026-01-05
Date: Mon, 12 Jan 2026 15:47:06 +0000
Message-ID: <477514.rc2682850345@nixpkgs.nixlore.dev>
In-Reply-To: <477514.patch.7899b4850fe2@nixpkgs.nixlore.dev>
References: <477514@nixpkgs.nixlore.dev> <477514.patch.7899b4850fe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477514#discussion_r2682850345
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gradlew-fdroid/package.nix b/pkgs/by-name/gr/gradlew-fdroid/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  pyproject = true;
> +
> +  build-system = with python3Packages; [
> +    hatchling
> +  ];
> +

```suggestion

  # no unit tests
  doCheck = false;

```
