From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxPackages.systemd: init
Date: Sat, 21 Nov 2026 20:03:16 +0000
Message-ID: <569853.c7068469156@nixpkgs.nixlore.dev>
In-Reply-To: <569853@nixpkgs.nixlore.dev>
References: <569853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569853#issuecomment-7068469156
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't touch `nixos/lib/testing/nodes.nix`, it's just the same file it is on master/staging at the moment (though I don't see where `systemd.package` is defined in there, so that confused me). The change I wanted to test is very simple: enabling `strictDeps` for the `systemd` package (https://github.com/NixOS/nixpkgs/pull/592293). I don't see how that can relate to the breakage directly, which is why I was wondering if this a general issue with the new test.
