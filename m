From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseview: 0.4.2-unstable-2024-03-14 -> 0.5.0-unstable-2025-05-15
Date: Wed, 08 Oct 2025 07:55:36 +0000
Message-ID: <449652.rc2412931258@nixpkgs.nixlore.dev>
In-Reply-To: <449652.patch.6a4536161964@nixpkgs.nixlore.dev>
References: <449652@nixpkgs.nixlore.dev> <449652.patch.6a4536161964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449652#discussion_r2412931258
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

Change the version back to 0.4.2. See also: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
