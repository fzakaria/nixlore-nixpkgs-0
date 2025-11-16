From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nwjs{,-sdk}: migrate to by-name, drop 32-bit support, 0.102.1 -> 0.111.1, use finalAttrs
Date: Sun, 16 Nov 2025 14:38:05 +0000
Message-ID: <462257.rc2531998262@nixpkgs.nixlore.dev>
In-Reply-To: <462257.patch.ae9504f0db25@nixpkgs.nixlore.dev>
References: <462257@nixpkgs.nixlore.dev> <462257.patch.ae9504f0db25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462257#discussion_r2531998262
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nw/nwjs-sdk/package.nix b/pkgs/by-name/nw/nwjs-sdk/package.nix
> @@ -0,0 +1,7 @@
> +{
> +  nwjs,
> +}:
> +
> +nwjs.override {
> +  sdk = true;
> +}

Missing trailing newline at end of file. Nix files should end with a newline character.
