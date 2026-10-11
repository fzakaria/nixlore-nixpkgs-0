From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototext: init at 0.3.0
Date: Sun, 11 Oct 2026 13:36:30 +0000
Message-ID: <572580.rc4241768658@nixpkgs.nixlore.dev>
In-Reply-To: <572580.patch.259af5471039@nixpkgs.nixlore.dev>
References: <572580@nixpkgs.nixlore.dev> <572580.patch.259af5471039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572580#discussion_r4241768658
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prototext/package.nix b/pkgs/by-name/pr/prototext/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  nix-update-script,
> +  stdenv,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "prototext";
> +  version = "0.3.0";
> +

```suggestion
```
nit
