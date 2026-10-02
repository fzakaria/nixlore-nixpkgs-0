From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: do not attempt to show def-value in `_module.check` error
Date: Fri, 02 Oct 2026 18:37:24 +0000
Message-ID: <569232.rc4168694619@nixpkgs.nixlore.dev>
In-Reply-To: <569232.patch.909171f72085@nixpkgs.nixlore.dev>
References: <569232@nixpkgs.nixlore.dev> <569232.patch.909171f72085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569232#discussion_r4168694619
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/submodule-check-undeclared-inf-rec.nix b/lib/tests/modules/submodule-check-undeclared-inf-rec.nix
> @@ -0,0 +1,17 @@
> [...]
> +          type = lib.types.str;
> +          default = "foo";
> +        };
> +      }
> +    ];
> +  };
> +
> +  # error: infinite recursion encountered

not anymore, right? I don't think we need a comment here.
