From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifi: 9.5.21 -> 10.0.156
Date: Thu, 20 Nov 2025 18:57:34 +0000
Message-ID: <463462.c3559584825@nixpkgs.nixlore.dev>
In-Reply-To: <463462@nixpkgs.nixlore.dev>
References: <463462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463462#issuecomment-3559584825
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why it says that `A test defined in passthru.tests did not pass.` - I've just checked (`NIXPKGS_ALLOW_UNFREE=1 nix-build -A nixosTests.unifi`) and it seems to work fine.

Still, it's a major upgrade, so needs a bit more thorough look - I'll go back to it over the weekend.
