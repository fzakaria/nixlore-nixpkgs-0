From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ifstate: init at 2.0.0
Date: Tue, 05 Aug 2025 05:16:20 +0000
Message-ID: <431047.rc2253129792@nixpkgs.nixlore.dev>
In-Reply-To: <431047.patch.a956dc122c3c@nixpkgs.nixlore.dev>
References: <431047@nixpkgs.nixlore.dev> <431047.patch.a956dc122c3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431047#discussion_r2253129792
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/if/ifstate/package.nix b/pkgs/by-name/if/ifstate/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    ]
> +    ++ lib.optional withConfigValidation jsonschema
> +    ++ lib.optional withShellColor pygments
> +    ++ lib.optional withWireguard wgnlpy;
> +
> +  pythonRemoveDeps = lib.optional (!withConfigValidation) "jsonschema";
> +
> +  # does not has unit tests

```suggestion
  # has no unit tests
```
or "does not have any unit tests"
