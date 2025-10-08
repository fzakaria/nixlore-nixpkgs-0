From: "maxmosk" <maxmosk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseview: 0.4.2-unstable-2024-03-14 -> 0.5.0-unstable-2025-05-15
Date: Wed, 08 Oct 2025 08:27:25 +0000
Message-ID: <449652.rc2413026518@nixpkgs.nixlore.dev>
In-Reply-To: <449652.rc2412931258@nixpkgs.nixlore.dev>
References: <449652@nixpkgs.nixlore.dev> <449652.rc2412931258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449652#discussion_r2413026518
X-GitHub-Login: maxmosk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/pulseview/default.nix b/pkgs/applications/science/electronics/pulseview/default.nix
> @@ -24,12 +24,13 @@
>  
>  stdenv.mkDerivation {
>    pname = "pulseview";
> -  version = "0.4.2-unstable-2024-03-14";
> +  version = "0.5.0-unstable-2025-05-15";

Okay, but why? Looks like right version is 0-unstable-2025-05-15 due to no release tag or branch.
btw `pulseview --version` prints 0.5.0
