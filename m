From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplip: 3.25.2 -> 3.26.4
Date: Wed, 03 Jun 2026 19:22:06 +0000
Message-ID: <526615.r4421982298@nixpkgs.nixlore.dev>
In-Reply-To: <526615@nixpkgs.nixlore.dev>
References: <526615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526615#pullrequestreview-4421982298
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/331800de5053fcebacf6813adb5db9c9dca22a0c/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/526615/commits/154d63c16c7a8393752bfa09c79c9317e15fefb7) onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/331800de5053fcebacf6813adb5db9c9dca22a0c).

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  ([*already done by @dotlambda*](https://github.com/NixOS/nixpkgs/pull/526615#issuecomment-4605522124))
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] Tested `hplipWithPlugin` with an HP LaserJet 1000 printer: NixOS loads firmware into printer as soon as printer is connected via USB, prints beautiful test page.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
