From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smithy: init at 1.68.0
Date: Tue, 28 Oct 2025 11:37:38 +0000
Message-ID: <455938.rc2469207469@nixpkgs.nixlore.dev>
In-Reply-To: <455938@nixpkgs.nixlore.dev>
References: <455938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455938#discussion_r2469207469
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smithy/package.nix b/pkgs/by-name/sm/smithy/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    mkdir -p $out
> +    cp -r bin/ lib/ conf/ $out/
> +
> +    # Replace bundled Java binaries with symlinks to Nix-provided JRE
> +    ln -sf ${jre}/bin/java $out/bin/java
> +    ln -sf ${jre}/bin/keytool $out/bin/keytool
> +
> +    if [ -f $out/bin/smithy ]; then

```suggestion
```
no need
