From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Mon, 06 Apr 2026 15:51:47 +0000
Message-ID: <494583.rc3040311161@nixpkgs.nixlore.dev>
In-Reply-To: <494583.patch.b3f38f8397bb@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev> <494583.patch.b3f38f8397bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#discussion_r3040311161
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/python-common.nix b/pkgs/by-name/ce/ceph/python-common.nix
> @@ -0,0 +1,29 @@
> [...]
> +  ceph-python,
> +  ceph-meta,
> +  ceph-src,
> +}:
> +
> +ceph-python.pkgs.buildPythonPackage {
> +  pname = "ceph-common";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
