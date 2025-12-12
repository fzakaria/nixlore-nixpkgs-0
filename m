From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rke2: extend documentation on package maintenance
Date: Fri, 12 Dec 2025 16:55:13 +0000
Message-ID: <469653.rc2614940849@nixpkgs.nixlore.dev>
In-Reply-To: <469653.patch.e02d79df35a8@nixpkgs.nixlore.dev>
References: <469653@nixpkgs.nixlore.dev> <469653.patch.e02d79df35a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469653#discussion_r2614940849
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rke2/README.md b/pkgs/applications/networking/cluster/rke2/README.md
> @@ -16,27 +16,116 @@ version skew policy.
> [...]
> +- Copy the version information of an existing release, its contents will be updated by the update
> +  script later on
> +  - `cp -r ./pkgs/applications/networking/cluster/rke2/1_34 ./pkgs/applications/networking/cluster/rke2/1_35`
> +- Add a new package block to [default.nix](./default.nix), you can copy an existing block from a
> +  previous release and update the version numbers
> +  - `rke2_1_35 = ...`
> +- Run the update script for the new package
> +  - `./pkgs/applications/networking/cluster/rke2/update-script.sh 35`

```suggestion
1. Copy the version information of an existing release, its contents will be updated by the update
  script later on
  - `cp -r ./pkgs/applications/networking/cluster/rke2/1_34 ./pkgs/applications/networking/cluster/rke2/1_35`
2. Add a new package block to [default.nix](./default.nix), you can copy an existing block from a
  previous release and update the version numbers
  - `rke2_1_35 = ...`
3. Run the update script for the new package
  - `./pkgs/applications/networking/cluster/rke2/update-script.sh 35`
```
Nitpick, but since it's a step-by-step I'd probably do this instead. Same with the `Handling EOL on unstable` section
