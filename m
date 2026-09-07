From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex-acp: 0.13.0 -> 1.10.0
Date: Mon, 07 Sep 2026 09:32:29 +0000
Message-ID: <551944.rc3948398126@nixpkgs.nixlore.dev>
In-Reply-To: <551944.patch.1ccbd9922117@nixpkgs.nixlore.dev>
References: <551944@nixpkgs.nixlore.dev> <551944.patch.1ccbd9922117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551944#discussion_r3948398126
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex-acp/package.nix b/pkgs/by-name/co/codex-acp/package.nix
> @@ -1,74 +1,59 @@
> [...]
> -  };
> -in
> -rustPlatform.buildRustPackage (finalAttrs: {
> +
> +buildNpmPackage (finalAttrs: {
>    pname = "codex-acp";
> -  version = "0.13.0";
> +  version = "1.7.0";

The latest is already 1.10.0, let's bump it to that directly
