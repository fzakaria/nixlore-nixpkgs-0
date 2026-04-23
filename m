From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixl: init at 1.0.1
Date: Thu, 23 Apr 2026 23:04:09 +0000
Message-ID: <512187.rc3134435570@nixpkgs.nixlore.dev>
In-Reply-To: <512187.patch.62e106f88779@nixpkgs.nixlore.dev>
References: <512187@nixpkgs.nixlore.dev> <512187.patch.62e106f88779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512187#discussion_r3134435570
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixl/package.nix b/pkgs/by-name/ni/nixl/package.nix
> @@ -0,0 +1,152 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    gitMinimal
> +    meson
> +    ninja
> +    pkg-config
> +    python3
> +    taskflow

Why's taskflow in both `nativeBuildInputs` and `buildInputs`?
