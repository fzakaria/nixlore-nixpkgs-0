From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fleet-{desktop,orbit}: init at 1.55.0
Date: Sat, 06 Jun 2026 21:09:21 +0000
Message-ID: <525702.rc3368238191@nixpkgs.nixlore.dev>
In-Reply-To: <525702.patch.7e52e1b78e19@nixpkgs.nixlore.dev>
References: <525702@nixpkgs.nixlore.dev> <525702.patch.7e52e1b78e19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525702#discussion_r3368238191
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1242,6 +1242,7 @@ in
>    openvswitch = runTest ./openvswitch.nix;
>    optee = runTestOn [ "aarch64-linux" ] ./optee.nix;
>    orangefs = runTest ./orangefs.nix;
> +  orbit = handleTestOn [ "x86_64-linux" ] ./orbit.nix { };

Please use runTestOn instead
