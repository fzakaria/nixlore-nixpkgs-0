From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdl-lsp: init at 6.7.1
Date: Sat, 05 Sep 2026 15:57:29 +0000
Message-ID: <560234.rc3941167702@nixpkgs.nixlore.dev>
In-Reply-To: <560234.patch.98693ffa886b@nixpkgs.nixlore.dev>
References: <560234@nixpkgs.nixlore.dev> <560234.patch.98693ffa886b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560234#discussion_r3941167702
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kd/kdl-lsp/package.nix b/pkgs/by-name/kd/kdl-lsp/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "kdl-lsp";
> +  version = "6.7.1";
> +

the ci issue:
```suggestion
__structuredAttrs = true;

```
