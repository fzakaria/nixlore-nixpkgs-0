From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bazel: bazel_6 -> bazel_7; bazel_6: drop
Date: Tue, 26 Aug 2025 12:14:43 +0000
Message-ID: <435096.rc2300804656@nixpkgs.nixlore.dev>
In-Reply-To: <435096.rc2300091544@nixpkgs.nixlore.dev>
References: <435096@nixpkgs.nixlore.dev> <435096.rc2300091544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435096#discussion_r2300804656
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -221,7 +225,8 @@ let
>      name = "bazel-build-${pname}-${version}";
>  
>      # See https://github.com/google/jax/blob/main/.bazelversion for the latest.
> -    bazel = bazel_6;
> +    #bazel = bazel_6;
> +    bazel = bazel;

The package is marked as `broken` and CI eval was happy; did this actually break the branch? Apologies for missing it, though.
