From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-cli: init at 0.11.1
Date: Mon, 29 Jun 2026 10:04:11 +0000
Message-ID: <535157.rc3490865432@nixpkgs.nixlore.dev>
In-Reply-To: <535157.patch.2b35ffed0abc@nixpkgs.nixlore.dev>
References: <535157@nixpkgs.nixlore.dev> <535157.patch.2b35ffed0abc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535157#discussion_r3490865432
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kotlin-cli/package.nix b/pkgs/by-name/ko/kotlin-cli/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  jre,
> +  makeWrapper,
> +  jdk25,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "kotlin-cli";
> +  version = "0.11.0";

Seems like [v0.11.1](https://github.com/JetBrains/kotlin-toolchain/releases/tag/v0.11.1) is released - would you like to update the package?
