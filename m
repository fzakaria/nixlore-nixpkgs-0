From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepseek-harness: init at 0.1.6-alpha.1
Date: Fri, 11 Sep 2026 14:20:14 +0000
Message-ID: <554081.c5635845964@nixpkgs.nixlore.dev>
In-Reply-To: <554081@nixpkgs.nixlore.dev>
References: <554081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554081#issuecomment-5635845964
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd add aarch64 if there's a maintainable way of doing so. To me that's having support for `nix-update-script` and having bots bumping versions or detecting breakages that need attention.

I've skimmed through pnp-based packages using nix-update-script ([query](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+pnpmDeps+nix-update-script+aarch64-linux+x86_64-linux&type=code)) and it no one else seems to need to branch out hashes (and it's honestly the first time I see that)


Now, I've got a few aarch64 SoCs around. I'll give it a shot.


---

BTW, looking at your diff, I noticed you forked at the time where I reached into setting `$DSH_CLIENT_TITLE`, but for the nixpkgs build setting `$DSH_CLIENT_BUILD_PROFILE="official"` seems more appropriate and gets rid of the weird-looking title and the build commit brand.
