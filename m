From: "skowalak" <skowalak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Thu, 25 Jun 2026 12:18:21 +0000
Message-ID: <527621.rc3474281872@nixpkgs.nixlore.dev>
In-Reply-To: <527621.rc3473838796@nixpkgs.nixlore.dev>
References: <527621@nixpkgs.nixlore.dev> <527621.rc3473838796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527621#discussion_r3474281872
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/matrix-authentication-service.nix b/nixos/tests/matrix/matrix-authentication-service.nix
> @@ -0,0 +1,401 @@
> +{ pkgs, ... }:

In my opinion we can remove the old test at `nixos/tests/matrix/matrix-authentication-service.nix`, as everything in there is also covered in the new test.
