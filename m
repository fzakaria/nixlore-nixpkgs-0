From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-system-tools: init at 1.4.0
Date: Sat, 11 Oct 2025 02:51:48 +0000
Message-ID: <444748.rc2422428311@nixpkgs.nixlore.dev>
In-Reply-To: <444748.patch.751be5e78052@nixpkgs.nixlore.dev>
References: <444748@nixpkgs.nixlore.dev> <444748.patch.751be5e78052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444748#discussion_r2422428311
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt-system-tools/package.nix b/pkgs/by-name/tt/tt-system-tools/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''

Should hugepages systemd units be installed as well?

https://github.com/tenstorrent/tt-system-tools/tree/main/hugepages-setup
