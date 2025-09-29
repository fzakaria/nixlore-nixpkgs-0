From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber-lsp: init at 0.1.18
Date: Mon, 29 Sep 2025 13:26:23 +0000
Message-ID: <447175.rc2387955299@nixpkgs.nixlore.dev>
In-Reply-To: <447175.patch.6402dc3b86d7@nixpkgs.nixlore.dev>
References: <447175@nixpkgs.nixlore.dev> <447175.patch.6402dc3b86d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447175#discussion_r2387955299
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amber-lsp/package.nix b/pkgs/by-name/am/amber-lsp/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +      "chumsky-1.0.0-alpha.7" = "sha256-eF48NeuUHdpwNf5+Ura6P7aXfCWHd/rziQTOomaPoic=";
> +    };
> +  };
> +  postPatch = ''ln -s ${./Cargo.lock} Cargo.lock'';
> +
> +  meta = {
> +    description = "Official language server for the Amber programming language";
> +    mainProgram = finalAttrs.pname;

```suggestion
    mainProgram = "amber-lsp";
```
https://github.com/NixOS/nixpkgs/issues/277994
