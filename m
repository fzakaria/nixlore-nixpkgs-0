From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] rke2: update all packages
Date: Wed, 18 Nov 2026 12:46:37 +0000
Message-ID: <589851.rc4614113709@nixpkgs.nixlore.dev>
In-Reply-To: <589851.patch.d29e96836e5e@nixpkgs.nixlore.dev>
References: <589851@nixpkgs.nixlore.dev> <589851.patch.d29e96836e5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589851#discussion_r4614113709
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rke2/1_35/versions.nix b/pkgs/applications/networking/cluster/rke2/1_35/versions.nix
> @@ -1,13 +1,13 @@
> [...]
> -  rke2TarballHash = "sha256-WtdKeJ/AbUJaY+ovYZAEpDpWNXYFvJwkPf2V533cIn8=";
> -  rke2VendorHash = "sha256-+OaVavHIG6Xx3bOBi90PXKI28dSQWtKHV8A+7EbbF7E=";
> -  k8sImageTag = "v1.35.8-rke2r1-build20260821";
> -  etcdVersion = "v3.6.14-k3s1-build20260819";
> +  rke2Version = "1.35.10+rke2r1";
> +  rke2Commit = "b9ef39138c61123c13e69d8e6a302435e42cfb5b";
> +  rke2TarballHash = "sha256-FwdI03QYu/GIByySg2Bqluj3ISMV+cNrmeJ7nD0Emas=";
> +  rke2VendorHash = "sha256-r42AILW5vwVLk1SL97OlqBgfVd99H8dX/uGlRT1NFtU=";

```suggestion
  rke2VendorHash = "sha256-j6L8CzS5mhYiMEbm+uWs23M5d0g+LApntHAc6TeOIx8=";
```
