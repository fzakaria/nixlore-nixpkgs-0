From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: fix `overrideAttrs` behavior for `cargoHash`
Date: Tue, 28 Apr 2026 17:02:59 +0000
Message-ID: <514218.c4337468728@nixpkgs.nixlore.dev>
In-Reply-To: <514218@nixpkgs.nixlore.dev>
References: <514218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514218#issuecomment-4337468728
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/435239 is a clear, incremental improvement, so i've merged that & re-scoped this PR to be _just_ `cargoHash` now that the other attrs are handled correctly.

https://github.com/NixOS/nixpkgs/pull/472287 looks to have been bogged down by bike-shedding that i don't have time to penetrate through atm. i'll give it a week and then force one of these forward if we're still stuck.
