From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.mirage-bootvar: init at 1.0.1
Date: Tue, 18 Aug 2026 13:20:47 +0000
Message-ID: <553889.rc3804416345@nixpkgs.nixlore.dev>
In-Reply-To: <553889.patch.3a106f647206@nixpkgs.nixlore.dev>
References: <553889@nixpkgs.nixlore.dev> <553889.patch.3a106f647206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553889#discussion_r3804416345
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mirage-bootvar/default.nix b/pkgs/development/ocaml-modules/mirage-bootvar/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  ounit2,
> +}:
> +
> +buildDunePackage (finalAttrs: {
> +  pname = "mirage-bootvar";
> +  version = "1.0.1";
> +
> +  minimalOCamlVersion = "4.08";

```suggestion
```

This redundant line can be safely removed.
