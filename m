From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: 3.6.18 -> 3.7.6
Date: Tue, 25 Nov 2025 23:27:36 +0000
Message-ID: <456356.rc2561909406@nixpkgs.nixlore.dev>
In-Reply-To: <456356.patch.b99f95e15865@nixpkgs.nixlore.dev>
References: <456356@nixpkgs.nixlore.dev> <456356.patch.b99f95e15865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456356#discussion_r2561909406
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hm/hmcl/package.nix b/pkgs/by-name/hm/hmcl/package.nix
> @@ -128,6 +131,7 @@ stdenv.mkDerivation (finalAttrs: {
>      mainProgram = "hmcl";
>      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
>      license = lib.licenses.gpl3Only;
> +    longDescription = "Note: terracotta-related functions are not available in this build yet.";

```suggestion
    longDescription = ''
      Hello Minecraft! Launcher (HMCL) is a free, open-source, and cross-platform Minecraft launcher.
      It provides comprehensive support for managing multiple game versions and mod loaders,
      including Forge, NeoForge, Fabric, Quilt, LiteLoader, and OptiFine.

      Note: HMCL manages the Terracotta binary internally. On NixOS, Terracotta-related features
      require `programs.nix-ld` to be enabled, as the runtime-downloaded binary is not patched.
    '';
```
