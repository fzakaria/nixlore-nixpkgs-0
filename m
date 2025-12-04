From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kup: remove top level to keep only kdePackages.kup
Date: Thu, 04 Dec 2025 15:21:00 +0000
Message-ID: <467798.rc2589506082@nixpkgs.nixlore.dev>
In-Reply-To: <467798.patch.796453e2ba60@nixpkgs.nixlore.dev>
References: <467798@nixpkgs.nixlore.dev> <467798.patch.796453e2ba60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467798#discussion_r2589506082
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -790,6 +790,7 @@ mapAliases {
>    kube3d = throw "'kube3d' has been renamed to/replaced by 'k3d'"; # Converted to throw 2025-10-27
>    kubei = throw "'kubei' has been renamed to/replaced by 'kubeclarity'"; # Converted to throw 2025-10-27
>    kubo-migrator-all-fs-repo-migrations = throw "'kubo-migrator-all-fs-repo-migrations' has been renamed to/replaced by 'kubo-fs-repo-migrations'"; # Converted to throw 2025-10-27
> +  kup = throw "Please use `kdePackages.kup` instead";

```suggestion
  kup = throw "The QT5 version of kup has been removed, please use `kdePackages.kup` that uses qt6 instead."; # Added 2025-12-04
```
