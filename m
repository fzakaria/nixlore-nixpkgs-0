From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yopass: init at 14.2.0
Date: Sat, 13 Sep 2025 22:42:13 +0000
Message-ID: <442730.rc2346995420@nixpkgs.nixlore.dev>
In-Reply-To: <442730.patch.5ba89d5ce2e0@nixpkgs.nixlore.dev>
References: <442730@nixpkgs.nixlore.dev> <442730.patch.5ba89d5ce2e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442730#discussion_r2346995420
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yopass/package.nix b/pkgs/by-name/yo/yopass/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    tag = "${version}";
> +    hash = "sha256-5iUiVASrvzpqnnCyV1mB8psF/ERaazc2/1riBeVIDag=";
> +  };
> +
> +  vendorHash = "sha256-5mC5l+ajnmyN+fbxuc/ub9QoKcF3T4xxPBu8H/RTncA=";
> +
> +  passthru = {
> +    inherit version;

```suggestion
```
