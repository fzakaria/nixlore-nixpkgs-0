From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weaver: 0.20.0 -> 0.21.2
Date: Wed, 11 Feb 2026 22:46:39 +0000
Message-ID: <487152.rc2795907223@nixpkgs.nixlore.dev>
In-Reply-To: <487152.patch.01fab05d9664@nixpkgs.nixlore.dev>
References: <487152@nixpkgs.nixlore.dev> <487152.patch.01fab05d9664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487152#discussion_r2795907223
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weaver/package.nix b/pkgs/by-name/we/weaver/package.nix
> @@ -3,30 +3,69 @@
> [...]
> +
> +  env = {
> +    CXXFLAGS = "-std=c++20";
> +    OPENSSL_NO_VENDOR = true;
> +  };
> +
> +  preBuild = ''
> +    # Build UI

```suggestion
```
