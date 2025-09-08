From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iocaine: init at 2.5.1
Date: Mon, 08 Sep 2025 10:47:38 +0000
Message-ID: <441137.rc2329868123@nixpkgs.nixlore.dev>
In-Reply-To: <441137.patch.8a9fa0f5e3d3@nixpkgs.nixlore.dev>
References: <441137@nixpkgs.nixlore.dev> <441137.patch.8a9fa0f5e3d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441137#discussion_r2329868123
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/io/iocaine/package.nix b/pkgs/by-name/io/iocaine/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rev = "${pname}-${version}";
> +    hash = "sha256-213QLpGBKSsT9r8O27PyMom5+OGPz0VtRBevxswISZA=";
> +  };
> +
> +  cargoHash = "sha256-EgPGDlJX/m+v3f/tGIO+saGHoYrtiWLZuMlXEvsgnxE=";
> +
> +  meta = {
> +    description = "The deadliest poison known to AI";

```suggestion
    description = "Deadliest poison known to AI";
```
