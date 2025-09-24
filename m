From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Wed, 24 Sep 2025 08:06:35 +0000
Message-ID: <445583.rc2374875033@nixpkgs.nixlore.dev>
In-Reply-To: <445583.patch.07850aa99344@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev> <445583.patch.07850aa99344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2374875033
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringboard/package.nix b/pkgs/by-name/ri/ringboard/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "ringboard";
> +
> +  # release version needs nightly, so we use a custom tree, see:
> +  # https://github.com/SUPERCILEX/clipboard-history/issues/22#issuecomment-3322075172
> +  version = "unstable-2025-09-23";

```suggestion
  version = "0.12.2-unstable-2025-09-23";
```
