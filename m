From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-diagrams: init at 0.9.0
Date: Sun, 19 Jul 2026 12:10:11 +0000
Message-ID: <495231.rc3610519280@nixpkgs.nixlore.dev>
In-Reply-To: <495231.patch.13061f1371c6@nixpkgs.nixlore.dev>
References: <495231@nixpkgs.nixlore.dev> <495231.patch.13061f1371c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495231#discussion_r3610519280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kube-diagrams/package.nix b/pkgs/by-name/ku/kube-diagrams/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    ps.pygraphviz
> +  ]);
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "kube-diagrams";
> +
> +  version = "0.8.0";
> +

```suggestion
  pname = "kube-diagrams";
  version = "0.8.0";

  __structuredAttrs = true;
  strictDeps = true;

```
new ci requirements
