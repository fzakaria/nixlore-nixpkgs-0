From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/networking: add eap tests
Date: Wed, 28 Jan 2026 17:30:17 +0000
Message-ID: <484773.rc2737738425@nixpkgs.nixlore.dev>
In-Reply-To: <484773@nixpkgs.nixlore.dev>
References: <484773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484773#discussion_r2737738425
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking/assets/eap/generate.sh b/nixos/tests/networking/assets/eap/generate.sh
> @@ -0,0 +1,13 @@
> +#!/usr/bin/env nix-shell

Instead of checking this into the repository, I'd suggest to generate the certificates as part of the test. Take a look at this test: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/custom-ca.nix#L11
