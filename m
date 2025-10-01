From: "mikeodr" <mikeodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsidp: init at 0.0.4, nixos/tsidp: init module
Date: Wed, 01 Oct 2025 16:45:53 +0000
Message-ID: <446033.rc2395222659@nixpkgs.nixlore.dev>
In-Reply-To: <446033.patch.7e5920bcf3b7@nixpkgs.nixlore.dev>
References: <446033@nixpkgs.nixlore.dev> <446033.patch.7e5920bcf3b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446033#discussion_r2395222659
X-GitHub-Login: mikeodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tsidp.nix b/nixos/modules/services/security/tsidp.nix
> @@ -0,0 +1,243 @@
> [...]
> +          SystemCallArchitectures = "native";
> +          SystemCallFilter = [ "@system-service" ];
> +        };
> +      };
> +  };
> +
> +  meta.maintainers = with maintainers; [
> +    akotro

```suggestion
    akotro
    mikeodr
```

Can add me if you like. Thanks for upstreaming this!
