From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Nixpkgs GitHub teams should match `lib.teams`
Date: Thu, 30 Oct 2025 09:31:06 +0000
Message-ID: <456365.c3466925568@nixpkgs.nixlore.dev>
In-Reply-To: <456365@nixpkgs.nixlore.dev>
References: <456365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456365#issuecomment-3466925568
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * `@NixOS/nixos-release-managers` […] It seems like a rename to `@NixOS/release-managers` would be in order, as they handle Nixpkgs releases too.


I think nixos-release-managers is fine, because we don't really distinguish between nixpkgs and NixOS releases in the same way we do for the nixpkgs and NixOS manuals, or nixpkgs-unstable and nixos-unstable.

You might argue that nixpkgs-release-managers is therefore a better name, but so far all release channels have been styled as `nixos-YY.MM`. Therefore, the current team name is at least consistent with the branch/channel names.
