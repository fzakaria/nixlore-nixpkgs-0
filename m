From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixVersions.nix_2_31: init at 2.31.0
Date: Thu, 28 Aug 2025 22:20:32 +0000
Message-ID: <437584.c3235119835@nixpkgs.nixlore.dev>
In-Reply-To: <437584@nixpkgs.nixlore.dev>
References: <437584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437584#issuecomment-3235119835
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should bring over the Boehm GC patch from the parallel marking PR: https://github.com/NixOS/nix/commit/0d559f0c1301af9bd2c6751761bff6490962d0ee. I don't see a problem with making it unconditional though. That would have to go into `dependencies.nix`. It already has an override for boehm.
