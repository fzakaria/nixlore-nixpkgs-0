From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseview: 0.4.2-unstable-2024-03-14 -> 0.5.0-unstable-2025-05-15
Date: Wed, 08 Oct 2025 08:49:27 +0000
Message-ID: <449652.rc2413098741@nixpkgs.nixlore.dev>
In-Reply-To: <449652.rc2412931258@nixpkgs.nixlore.dev>
References: <449652@nixpkgs.nixlore.dev> <449652.rc2412931258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449652#discussion_r2413098741
X-GitHub-Login: vifino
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

There were stable releases for pulseview, the latest one is 0.4.2 (see [sigrok Downloads](https://sigrok.org/wiki/Downloads)) even if they aren't tagged in git.
Policy is to use the previous stable version as base.
