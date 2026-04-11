From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: add libxkbcommon and jdk 25, don't use system glfw by default
Date: Sat, 11 Apr 2026 03:09:16 +0000
Message-ID: <508813.rc3067495549@nixpkgs.nixlore.dev>
In-Reply-To: <508813.patch.38704fd7ae43@nixpkgs.nixlore.dev>
References: <508813@nixpkgs.nixlore.dev> <508813.patch.38704fd7ae43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508813#discussion_r3067495549
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hm/hmcl/package.nix b/pkgs/by-name/hm/hmcl/package.nix

```suggestion
longDescription = ''
     Hello Minecraft! Launcher (HMCL) is a free, open-source, and cross-platform Minecraft launcher.
     It provides comprehensive support for managing multiple game versions and mod loaders,
     including Forge, NeoForge, Fabric, Quilt, LiteLoader, and OptiFine.
     
     Starting with Minecraft 1.26.1, Wayland support can be enabled
     by adding the JDK arguments -DMC_DEBUG_ENABLED and
     -DMC_DEBUG_PREFER_WAYLAND. If needed, configure them in
     HMCL's advanced settings.
   '';
```
