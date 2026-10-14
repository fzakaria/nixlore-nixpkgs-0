From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd-boot: add install-time unified kernel images
Date: Wed, 14 Oct 2026 23:29:15 +0000
Message-ID: <570723.c6180764785@nixpkgs.nixlore.dev>
In-Reply-To: <570723@nixpkgs.nixlore.dev>
References: <570723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570723#issuecomment-6180764785
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR; I’m closing per https://github.com/NixOS/nixpkgs/issues/549372#issuecomment-6180729691, as we already have a UKI builder in-tree that this would duplicate the functionality of, and we’re trying to move more in the direction of moving things out of the the bootloader scripts.
