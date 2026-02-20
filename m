From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgtcalc: init at 0-unstable-2025-10-11
Date: Fri, 20 Feb 2026 00:46:26 +0000
Message-ID: <490759.rc2830838180@nixpkgs.nixlore.dev>
In-Reply-To: <490759.patch.2576304f74c5@nixpkgs.nixlore.dev>
References: <490759@nixpkgs.nixlore.dev> <490759.patch.2576304f74c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490759#discussion_r2830838180
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cg/cgtcalc/package.nix b/pkgs/by-name/cg/cgtcalc/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  # libIndexStore.so: cannot open shared object file: No such file or directory
> +  # https://github.com/NixOS/nixpkgs/issues/379859
> +  #doCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A UK capital gains tax calculator written in Swift";

```suggestion
    description = "UK capital gains tax calculator written in Swift";
```
