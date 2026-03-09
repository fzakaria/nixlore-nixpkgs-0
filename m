From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feat: add aarch64 lmstudio package
Date: Mon, 09 Mar 2026 09:05:28 +0000
Message-ID: <491906.c4022227596@nixpkgs.nixlore.dev>
In-Reply-To: <491906@nixpkgs.nixlore.dev>
References: <491906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491906#issuecomment-4022227596
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merged because this is OK and I just got back from Planet Nix so got through my queue. 😊

However, I'd like to see a follow up that makes the derivation a little cleaner.

- The system comparison is not exactly the normal way to go about this (isAarch64, isLinux, and isDarwin on stdenv.hostPlatform are the right way).
- IMO the layout of this derivation set (especially the weird hash naming scheme) is a little strange and may want to be written out to a JSON file the update script can deal with.
- Maybe some of the arguments to callPackage are unnecessary, I don't know.
