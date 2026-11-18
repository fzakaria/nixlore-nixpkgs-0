From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] rke2: update all packages
Date: Wed, 18 Nov 2026 12:45:39 +0000
Message-ID: <589851.rc4614102191@nixpkgs.nixlore.dev>
In-Reply-To: <589851.patch.33b5b0e64c0f@nixpkgs.nixlore.dev>
References: <589851@nixpkgs.nixlore.dev> <589851.patch.33b5b0e64c0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589851#discussion_r4614102191
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rke2/1_34/versions.nix b/pkgs/applications/networking/cluster/rke2/1_34/versions.nix
> @@ -1,13 +1,13 @@
> [...]
> -  rke2TarballHash = "sha256-jrXi8KZmq+yGSKaVUUsZ+mNKzV1cSTOLPkPFye+OdpI=";
> -  rke2VendorHash = "sha256-AYsoVlykxpyIeVpuXpEY4uKJ3NyzRlOdOiJJl22m8VA=";
> -  k8sImageTag = "v1.34.11-rke2r1-build20260821";
> -  etcdVersion = "v3.6.14-k3s1-build20260819";
> +  rke2Version = "1.34.13+rke2r1";
> +  rke2Commit = "5f4b3c5ba1c67b5aee95dbf055faecdb261872fb";
> +  rke2TarballHash = "sha256-tFh5lewXdc0XJuO0AwCVjYO8hqO1kgFNby3TGfOeXl8=";
> +  rke2VendorHash = "sha256-XYvWGbAsZhu6UVWtdzmT/Cvy1Jr2N1dUYVQz8BpbDKs=";

```suggestion
  rke2VendorHash = "sha256-ydqVPQ+Pp6OCFWaCQ0de+IoV+udJ8fHgMtjElLlAmD8=";
```
