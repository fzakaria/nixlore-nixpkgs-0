From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] compactc: add Compact - smart contract language for Midnight Network
Date: Thu, 14 May 2026 00:45:59 +0000
Message-ID: <519445.rc3238301083@nixpkgs.nixlore.dev>
In-Reply-To: <519445.patch.220155f88827@nixpkgs.nixlore.dev>
References: <519445@nixpkgs.nixlore.dev> <519445.patch.220155f88827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519445#discussion_r3238301083
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/compact/package.nix b/pkgs/by-name/co/compact/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    cp obj/format-compact $out/bin
> +    cp obj/fixup-compact $out/bin
> +    chmod +x $out/bin/compactc $out/bin/format-compact $out/bin/fixup-compact
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Compact Compiler  — Smart contract language for Midnight Network";

```suggestion
    description = "Compact Compiler - Smart contract language for Midnight Network";
```
