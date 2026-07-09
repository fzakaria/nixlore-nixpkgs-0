From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot-mono: remove runtime dependency on .NET SDK
Date: Thu, 09 Jul 2026 13:38:22 +0000
Message-ID: <539798.rc3552019698@nixpkgs.nixlore.dev>
In-Reply-To: <539798.patch.75f18644bf49@nixpkgs.nixlore.dev>
References: <539798@nixpkgs.nixlore.dev> <539798.patch.75f18644bf49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539798#discussion_r3552019698
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
> @@ -95,7 +95,6 @@ let
>    arch = stdenv.hostPlatform.linuxArch;
>  
>    dotnet-sdk = if withMono then dotnetCorePackages.sdk_8_0-source else null;
> -  dotnet-sdk_alt = if withMono then dotnetCorePackages.sdk_9_0-source else null;

We should make sure we still have test coverage for testing with different SDK versions.
