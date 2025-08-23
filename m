From: "Dinth" <Dinth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcamera: libcamera is not installed. Adding '/nix/store/src/ipa' to the IPA search path
Date: Sat, 23 Aug 2025 17:39:48 +0000
Message-ID: <435350.c3217209012@nixpkgs.nixlore.dev>
In-Reply-To: <435350@nixpkgs.nixlore.dev>
References: <435350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435350#issuecomment-3217209012
X-GitHub-Login: Dinth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant isnt libcamera a dynamically linked library WP is linking to?

The current config is here: https://github.com/Dinth/nixos-config/blob/main/hosts/michal-surface-go/hardware-configuration.nix#L50, but i tried many different configs, different kernels (6.12.x, 6.15 with surface patches, 6.16) and the result is always the same
