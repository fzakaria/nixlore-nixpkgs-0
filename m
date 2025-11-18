From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archi: drop
Date: Tue, 18 Nov 2025 20:15:04 +0000
Message-ID: <462964.rc2539595707@nixpkgs.nixlore.dev>
In-Reply-To: <462964.rc2539578335@nixpkgs.nixlore.dev>
References: <462964@nixpkgs.nixlore.dev> <462964.rc2539578335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462964#discussion_r2539595707
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -242,7 +242,6 @@ in
>    apparmor = runTest ./apparmor;
>    appliance-repart-image = runTest ./appliance-repart-image.nix;
>    appliance-repart-image-verity-store = runTest ./appliance-repart-image-verity-store.nix;
> -  archi = runTest ./archi.nix;
>    aria2 = runTest ./aria2.nix;

No, tests are not something you consume as a downstream user.
