From: "Coca162" <Coca162@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ss14-launcher: rename from space-station-14-launcher; fix `__structuredAttrs` typo & `makeWrapperArgs`
Date: Wed, 21 Oct 2026 13:31:29 +0000
Message-ID: <576621.rc4337441395@nixpkgs.nixlore.dev>
In-Reply-To: <576621.rc4336817898@nixpkgs.nixlore.dev>
References: <576621@nixpkgs.nixlore.dev> <576621.rc4336817898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576621#discussion_r4337441395
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/ss14/package.nix b/pkgs/by-name/ss/ss14/package.nix

To note my disagreement isn't with the name `SS14.Launcher` (the name fits dotnet [guidelines](https://learn.microsoft.com/en-us/dotnet/standard/design-guidelines/names-of-assemblies-and-dlls) pretty well imo), if we could magically have dots in nix identifiers I would be in favor of ss14.launcher (like how the [AUR package](https://aur.archlinux.org/packages/ss14.launcher) has it).

I do have to agree though with the logic behind this, even if I find it unfortunate that once again the pname of the project is going to cause the output to have inconsistent casing.
