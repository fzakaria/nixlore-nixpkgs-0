From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flow-state: init at 1.0.3
Date: Fri, 03 Oct 2025 07:15:24 +0000
Message-ID: <448005.rc2401019280@nixpkgs.nixlore.dev>
In-Reply-To: <448005.rc2400437893@nixpkgs.nixlore.dev>
References: <448005@nixpkgs.nixlore.dev> <448005.rc2400437893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448005#discussion_r2401019280
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flow-state/package.nix b/pkgs/by-name/fl/flow-state/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "flow_state";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-7j8W370lr/QaLL+T7N/2SlcrPe+dTW5zlNPL7+U/Vog=";
> +  };
> +
> +  cargoHash = "sha256-IY4Kd43zLIGRjQbkeZddl6ayRv997HuSKV1DKI8Z6BY=";
> +
> +  meta = with lib; {

https://github.com/NixOS/nixpkgs/issues/371862
