From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codediff: init at 0.28.1
Date: Sun, 22 Nov 2026 10:09:12 +0000
Message-ID: <590580.rc4657649930@nixpkgs.nixlore.dev>
In-Reply-To: <590580.patch.70fed8e03a22@nixpkgs.nixlore.dev>
References: <590580@nixpkgs.nixlore.dev> <590580.patch.70fed8e03a22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590580#discussion_r4657649930
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codediff/package.nix b/pkgs/by-name/co/codediff/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    "--skip=it_works_on_this_repository"
> +    # These tests spawn the binary on a real PTY, which is not available
> +    # in the Nix build sandbox.
> +    "--skip=terminal::"
> +  ];
> +  
> +  __darwinAllowLocalNetworking = true;
> +

```suggestion
```
I think this was not helpful in the end.
