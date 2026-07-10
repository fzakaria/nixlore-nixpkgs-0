From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {hister,nixos/hister,nixosTests.hister}: init at 0.17.0
Date: Fri, 10 Jul 2026 03:42:38 +0000
Message-ID: <512162.rc3556229443@nixpkgs.nixlore.dev>
In-Reply-To: <512162.patch.f5087b90fbe2@nixpkgs.nixlore.dev>
References: <512162@nixpkgs.nixlore.dev> <512162.patch.f5087b90fbe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512162#discussion_r3556229443
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hister/package.nix b/pkgs/by-name/hi/hister/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +  strictDeps = true;
> +
> +  vendorHash = "sha256-q8t+kUkQKx1JTmUwxfC144hlGHBfxVqDpGnlX1tSHmA=";
> +  proxyVendor = true;
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    makeBinaryWrapper

Does this need to be makeBinary? Or just makeWrapper?
