From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invoiceplane: fix build
Date: Tue, 26 Aug 2025 22:01:22 +0000
Message-ID: <437203.rc2302235391@nixpkgs.nixlore.dev>
In-Reply-To: <437203.patch.8ff9f7c80eff@nixpkgs.nixlore.dev>
References: <437203@nixpkgs.nixlore.dev> <437203.patch.8ff9f7c80eff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437203#discussion_r2302235391
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/invoiceplane/package.nix b/pkgs/by-name/in/invoiceplane/package.nix
> @@ -24,23 +25,25 @@ php.buildComposerProject2 (finalAttrs: {
> [...]
> +    src = fetchFromGitHub {
> +      owner = "InvoicePlane";
> +      repo = "InvoicePlane";
> +      tag = "v${version}";
> +      hash = "sha256-XNjdFWP5AEulbPZcMDXYSdDhaLWlgu3nnCSFnjUjGpk=";
> +    };
> +    patches = fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/InvoicePlane/InvoicePlane/pull/1306.patch";

The PR is not merged, we should fetch the individual commit instead.
