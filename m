From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-cli: init at 0.11.1
Date: Mon, 29 Jun 2026 10:03:08 +0000
Message-ID: <535157.rc3490859921@nixpkgs.nixlore.dev>
In-Reply-To: <535157.patch.2b35ffed0abc@nixpkgs.nixlore.dev>
References: <535157@nixpkgs.nixlore.dev> <535157.patch.2b35ffed0abc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535157#discussion_r3490859921
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kotlin-cli/package.nix b/pkgs/by-name/ko/kotlin-cli/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Kotlin Toolchain CLI";
> +    homepage = "https://github.com/JetBrains/kotlin-toolchain";
> +    license = lib.licenses.asl20;
> +    maintainers = [ lib.maintainers.dshatz ];
> +    platforms = jre.meta.platforms;

I'm not familiar enough with the Kotlin toolchain to make a reliable suggestion, but could you add a [`meta.sourceProvenance`](https://nixos.org/manual/nixpkgs/stable/#sec-meta-sourceProvenance) field? Potentially [`lib.sourceTypes.binaryBytecode`](https://nixos.org/manual/nixpkgs/stable/#lib.sourceTypes.binaryBytecode) would be a good fit.
