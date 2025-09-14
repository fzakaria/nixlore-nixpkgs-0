From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: 0.5.0-rc.6 -> 0.5.0-rc.7
Date: Sun, 14 Sep 2025 10:07:24 +0000
Message-ID: <440963.rc2347233060@nixpkgs.nixlore.dev>
In-Reply-To: <440963.rc2347212591@nixpkgs.nixlore.dev>
References: <440963@nixpkgs.nixlore.dev> <440963.rc2347212591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440963#discussion_r2347233060
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-continuwuity/cargolock.patch b/pkgs/by-name/ma/matrix-continuwuity/cargolock.patch
> @@ -0,0 +1,28 @@
> [...]
> +@@ -593,8 +593,8 @@ rev = "e4ae7628fe4fcdacef9788c4c8415317a4489941"
> + # Allows no-aaaa option in resolv.conf
> + # Use 1-indexed line numbers when displaying parse error messages
> + [patch.crates-io.resolv-conf]
> +-git = "https://forgejo.ellis.link/continuwuation/resolv-conf"
> +-rev = "56251316cc4127bcbf36e68ce5e2093f4d33e227"
> ++git = "https://github.com/savyajha/resolv-conf"
> ++rev = "5cf2c11e4fd8e9e90baa508649a0b3e5588bfc7e"

Already done and pushed. :)
