From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stalwart: add module-specific `stateVersion`, clean up and switch logging from stdout to journal
Date: Sun, 19 Apr 2026 23:26:58 +0000
Message-ID: <489143.c4277065525@nixpkgs.nixlore.dev>
In-Reply-To: <489143@nixpkgs.nixlore.dev>
References: <489143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489143#issuecomment-4277065525
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you haven't seen it, I'm campaigning for a different per-module `stateVersion` pattern as introduced [here](https://github.com/NixOS/nixpkgs/pull/509450). Since as of this PR, it seems you don't depend at all on `system.stateVersion`, there's no actual conflict between the two patterns — I'm only going to try to migrate modules that use `system.stateVersion`. But since you're talking about how no other modules do this and considering using `system.stateVersion` to produce a default here, you might want to keep an eye on this.
