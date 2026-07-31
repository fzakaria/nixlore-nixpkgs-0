From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liteparse: 1.5.3 -> 2.8.0
Date: Fri, 31 Jul 2026 07:47:44 +0000
Message-ID: <545013.rc3688886255@nixpkgs.nixlore.dev>
In-Reply-To: <545013.patch.be5fab7fd396@nixpkgs.nixlore.dev>
References: <545013@nixpkgs.nixlore.dev> <545013.patch.be5fab7fd396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545013#discussion_r3688886255
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liteparse/package.nix b/pkgs/by-name/li/liteparse/package.nix
> @@ -1,50 +1,155 @@
> [...]
> +          "pdfium-linux-x64" = "sha256-r5byH9jp1TlVAT2tHRewA9ASACXnh7fOYRpoXVcodZQ=";
> +          "pdfium-linux-arm64" = "sha256-6B7ER90ACX6y/CbP+IvlPqMhSVcRpDr56ntQvr3qkiY=";
> +        }
> +        .${asset};
> +    in
> +    stdenv.mkDerivation {
> +      pname = "pdfium";
> +      version = "chromium-7897";

```suggestion
      version = "chromium-7897";
      
      __structuredAttrs = true;
      strictDeps = true;
```
