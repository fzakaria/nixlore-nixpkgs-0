From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codediff: init at 0.28.1
Date: Fri, 20 Nov 2026 10:11:33 +0000
Message-ID: <590580.rc4641163903@nixpkgs.nixlore.dev>
In-Reply-To: <590580.patch.70fed8e03a22@nixpkgs.nixlore.dev>
References: <590580@nixpkgs.nixlore.dev> <590580.patch.70fed8e03a22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590580#discussion_r4641163903
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codediff/package.nix b/pkgs/by-name/co/codediff/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    # in the Nix build sandbox.
> +    "--skip=terminal::"
> +  ];
> +
> +  meta = {
> +    description = "A terminal reviewer for Git changes";
> +    homepage = "https://github.com/esmuellert/codediff";
> +    changelog = "https://github.com/esmuellert/codediff/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/esmuellert/codediff/releases/tag/${finalAttrs.src.tag}";
```
