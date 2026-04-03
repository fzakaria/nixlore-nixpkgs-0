From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Fri, 03 Apr 2026 08:40:18 +0000
Message-ID: <506150.rc3032019492@nixpkgs.nixlore.dev>
In-Reply-To: <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3032019492
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  testers,
> +}:
> +let
> +  version = "2026.03";
> +in
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "mpm";
> +  inherit version;

```suggestion
  version = "2026.03";
```

You are already using `finalAttrs`, just refer to `finalAttrs.version` instead.
