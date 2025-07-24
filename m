From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Thu, 24 Jul 2025 21:03:11 +0000
Message-ID: <428076.c3114941006@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3114941006
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without wanting to derail this discussion too much, do we know why 2.18 was dropped?

It'd be nice to have it back if we want to treat it as our minimum version.

As for 2.3, that will be 6 years old in September. I think it is ok to bump our "minimum" if there's a strong reason (like CVEs).

---

I agree in principle that it is more important to run CI on minimum versions, because that is where issues are most likely to be missed by local testing.

Ideally we would test on all versions, but beyond the basic "parse" tests that'd be way too expensive.
