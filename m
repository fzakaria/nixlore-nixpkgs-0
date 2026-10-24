From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.nspawn-interactive: use standard wait timeouts
Date: Sat, 24 Oct 2026 23:07:37 +0000
Message-ID: <578540.rc4368874980@nixpkgs.nixlore.dev>
In-Reply-To: <578540.patch.87cce2ca8aa2@nixpkgs.nixlore.dev>
References: <578540@nixpkgs.nixlore.dev> <578540.patch.87cce2ca8aa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578540#discussion_r4368874980
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/nspawn-interactive.nix b/nixos/tests/nixos-test-driver/nspawn-interactive.nix

I think in the failure log, this took more than 30s to wait for `xdotool search --sync` to succeed. Now we are going to wait up to 15 mins.
