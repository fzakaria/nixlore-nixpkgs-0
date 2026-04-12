From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-podman-exporter: init at 2.0.0
Date: Sun, 12 Apr 2026 21:53:15 +0000
Message-ID: <507097.rc3070225179@nixpkgs.nixlore.dev>
In-Reply-To: <507097.patch.d70e8bc28afa@nixpkgs.nixlore.dev>
References: <507097@nixpkgs.nixlore.dev> <507097.patch.d70e8bc28afa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507097#discussion_r3070225179
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-podman-exporter/package.nix b/pkgs/by-name/pr/prometheus-podman-exporter/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    "remote"
> +    "containers_image_openpgp"
> +    "systemd"
> +  ]
> +  ++ (lib.optionals (!withBtrfs) [
> +    "exclude_graphdriver_btrfs"
> +    "btrfs_noversion"
> +  ]);

```suggestion
  ++ lib.optionals (!withBtrfs) [
    "exclude_graphdriver_btrfs"
    "btrfs_noversion"
  ];
```
