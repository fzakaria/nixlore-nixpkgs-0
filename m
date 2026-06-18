From: "Atemo-C" <Atemo-C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gnome-control-center
Date: Thu, 18 Jun 2026 10:38:38 +0000
Message-ID: <532819.c4741112146@nixpkgs.nixlore.dev>
In-Reply-To: <532819@nixpkgs.nixlore.dev>
References: <532819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532819#issuecomment-4741112146
X-GitHub-Login: Atemo-C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Builds fine locally on commit [7890ba0](https://github.com/NixOS/nixpkgs/commit/7890ba0a99c064446fe2178ef2f8e3abdf6ec42a), let's see if the next hydra cycle build works.

Build still fails on my system, with the latest of `nixos-unstable-small` as of the time of writing this. The next build (ID 331650742) is scheduled to be built soon, so, let us indeed wait and see. I sure hope this is not one of those "broken only on my system" kind of deal…

Edit: I built https://hydra.nixos.org/build/331650742 on a few machines, the error does indeed occur. We should see it happen or be resolved in Hydra within the coming cycle.
