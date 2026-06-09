From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcan: init at 0.1.0-unstable-2026-06-08
Date: Tue, 09 Jun 2026 18:40:23 +0000
Message-ID: <529974.c4662902913@nixpkgs.nixlore.dev>
In-Reply-To: <529974@nixpkgs.nixlore.dev>
References: <529974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529974#issuecomment-4662902913
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossSmyth

Thanks for taking a look. Could you point me to the specific guideline this fails? I'd like to fix whatever's concretely wrong.

The package builds on all platforms, CI is green, and `nixpkgs-review` passed. It's a general-purpose Nix utility - it lists and prunes GC roots ranked by transitive closure size and age - so it seems broadly useful to any Nix user rather than NUR-niche. That's the same problem space as `nix-du`, which already lives in nixpkgs.

If the concern is the lack of a tagged upstream release, I'm happy to ping upstream to cut a `v0.1.0` and repackage against the tag. Just let me know what specifically needs to change.
