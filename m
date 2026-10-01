From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: 26.06 -> 26.09
Date: Thu, 01 Oct 2026 21:39:22 +0000
Message-ID: <566767.c5941192961@nixpkgs.nixlore.dev>
In-Reply-To: <566767@nixpkgs.nixlore.dev>
References: <566767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566767#issuecomment-5941192961
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix hardening is known to cause problems when building coreboot. You gotta disable it in your derivation/nix-shell
