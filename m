From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildLakePackage, leanPackages: init
Date: Sat, 21 Mar 2026 20:03:21 +0000
Message-ID: <497946.c4104218542@nixpkgs.nixlore.dev>
In-Reply-To: <497946@nixpkgs.nixlore.dev>
References: <497946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497946#issuecomment-4104218542
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl — this adds a new `build-support/lake/` builder and `leanPackages` set using `lib.makeScope`, structurally similar to coqPackages. Would appreciate a look at the nix infrastructure side (setup hooks, FOD, scope wiring) when you have a chance — the Lean domain side has been reviewed by @jthulhu and @Coda-Coda.
