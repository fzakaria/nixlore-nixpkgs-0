From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsgolint: init at 0.10.1
Date: Tue, 13 Jan 2026 16:42:13 +0000
Message-ID: <477753.rc2687218527@nixpkgs.nixlore.dev>
In-Reply-To: <477753.rc2687043722@nixpkgs.nixlore.dev>
References: <477753@nixpkgs.nixlore.dev> <477753.rc2687043722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477753#discussion_r2687218527
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tsgolint/package.nix b/pkgs/by-name/ts/tsgolint/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  findutils,
> +  applyPatches,
> +  go,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "tsgolint";
> +  version = "v0.10.1";

#479740
