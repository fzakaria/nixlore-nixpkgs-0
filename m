From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protopedal: init at 2.5
Date: Sat, 16 Aug 2025 00:09:52 +0000
Message-ID: <432559.rc2280048109@nixpkgs.nixlore.dev>
In-Reply-To: <432559.patch.c70771cc5fa6@nixpkgs.nixlore.dev>
References: <432559@nixpkgs.nixlore.dev> <432559.patch.c70771cc5fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432559#discussion_r2280048109
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protopedal/package.nix b/pkgs/by-name/pr/protopedal/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +        protopedal --help
> +        touch $out
> +      '';
> +    };
> +  };
> +
> +  meta = {
> +    description = "Compatibility tool for sim racing pedals and force feedback steering wheels.";

```suggestion
    description = "Compatibility tool for sim racing pedals and force feedback steering wheels";
```
Not end with a period
