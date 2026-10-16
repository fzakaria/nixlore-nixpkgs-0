From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] command-not-found: init package
Date: Fri, 16 Oct 2026 21:51:34 +0000
Message-ID: <574536.rc4299694645@nixpkgs.nixlore.dev>
In-Reply-To: <574536.patch.0d86b7ea3a31@nixpkgs.nixlore.dev>
References: <574536@nixpkgs.nixlore.dev> <574536.patch.0d86b7ea3a31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574536#discussion_r4299694645
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/command-not-found.nix b/nixos/tests/command-not-found.nix
> @@ -0,0 +1,50 @@
> [...]
> +          message = "command-not-found should not conflict with minimal profile's definition.";
> +        }
> +      ];
> +      imports = [ (modulesPath + "/profiles/minimal.nix") ];
> +      programs.command-not-found.dbPath = lib.toFile "fake-db" "";
> +    };
> +
> +  testScript = _: /* python */ ''


```suggestion
  testScript = /* python */ ''
```
