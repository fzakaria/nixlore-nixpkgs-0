From: "ysndr" <ysndr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mermaid-rs-renderer: init at 0.3.1
Date: Thu, 02 Apr 2026 15:31:15 +0000
Message-ID: <489092.rc3028790205@nixpkgs.nixlore.dev>
In-Reply-To: <489092.patch.0c2df7fab59d@nixpkgs.nixlore.dev>
References: <489092@nixpkgs.nixlore.dev> <489092.patch.0c2df7fab59d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489092#discussion_r3028790205
X-GitHub-Login: ysndr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mermaid-rs-renderer/package.nix b/pkgs/by-name/me/mermaid-rs-renderer/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "mermaid-rs-renderer";
> +  version = "0.2.0";

Upstream is at 0.2.1 already
