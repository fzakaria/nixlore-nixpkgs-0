From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Mon, 06 Apr 2026 15:52:54 +0000
Message-ID: <494583.rc3040315728@nixpkgs.nixlore.dev>
In-Reply-To: <494583.patch.d767cd1c72f8@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev> <494583.patch.d767cd1c72f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#discussion_r3040315728
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/rocksdb.nix b/pkgs/by-name/ce/ceph/rocksdb.nix
> @@ -0,0 +1,14 @@
> [...]
> +}:
> +
> +rocksdb.overrideAttrs {
> +  version = "7.9.2";
> +  src = fetchFromGitHub {
> +    owner = "facebook";
> +    repo = "rocksdb";
> +    tag = "v7.9.2";

```suggestion
    tag = "v${version}";
```
