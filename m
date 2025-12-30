From: "l4l4l4l4" <l4l4l4l4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xray-tun: init at 0.0.8
Date: Tue, 30 Dec 2025 10:24:56 +0000
Message-ID: <475169.rc2652697318@nixpkgs.nixlore.dev>
In-Reply-To: <475169.rc2651905878@nixpkgs.nixlore.dev>
References: <475169@nixpkgs.nixlore.dev> <475169.rc2651905878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475169#discussion_r2652697318
X-GitHub-Login: l4l4l4l4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xray-tun/package.nix b/pkgs/by-name/xr/xray-tun/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  buildGoModule,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +buildGoModule {
> +  pname = "xray-tun";
> +  version = "0.0.8-unstable-2025-12-29";

Could I not? I don't mind -unstable- in my packages' versions, neither does documentation.
