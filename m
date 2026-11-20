From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codediff: init at 0.28.1
Date: Fri, 20 Nov 2026 13:22:56 +0000
Message-ID: <590580.rc4642940084@nixpkgs.nixlore.dev>
In-Reply-To: <590580.patch.70fed8e03a22@nixpkgs.nixlore.dev>
References: <590580@nixpkgs.nixlore.dev> <590580.patch.70fed8e03a22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590580#discussion_r4642940084
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codediff/package.nix b/pkgs/by-name/co/codediff/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    "--skip=it_works_on_this_repository"
> +    # These tests spawn the binary on a real PTY, which is not available
> +    # in the Nix build sandbox.
> +    "--skip=terminal::"
> +  ];
> +
> +  meta = {
> +    description = "A terminal reviewer for Git changes";

```suggestion
    description = "Terminal reviewer for Git changes";
```
Missed this one earlier: https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
