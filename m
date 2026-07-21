From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diesel-guard: init at 0.12.0
Date: Tue, 21 Jul 2026 23:40:26 +0000
Message-ID: <542319.rc3626418292@nixpkgs.nixlore.dev>
In-Reply-To: <542319@nixpkgs.nixlore.dev>
References: <542319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542319#discussion_r3626418292
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diesel-guard/package.nix b/pkgs/by-name/di/diesel-guard/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pname = "diesel-guard";
> +  version = "0.12.0";
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchCrate {
> +    inherit version;

```suggestion
    inherit (finalAttrs) version;
```
