From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "maintainers: init kaynetik"
Date: Fri, 10 Apr 2026 11:09:10 +0000
Message-ID: <508528.c4223217434@nixpkgs.nixlore.dev>
In-Reply-To: <508528@nixpkgs.nixlore.dev>
References: <508528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508528#issuecomment-4223217434
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol we have a documented rule that existing maintainers should be given at least a week to provide feedback on patches that affect their packages. This rule is quite often violated by existing committers, for both human generated and, especially, bot generated patches. We could probably add an explicit rule on expanding maintainers list, if it helps.

---

To be transparent, I was the one who asked for the revert on Matrix, though it seems others had similar concerns in their minds. My primary concern here is that the merge bot allows to merge seemingly innocuous version bump patches that break packages or, worse, [deliver malware](https://github.com/NixOS/nixpkgs/pull/501803) to our ecosystem (intentionally or unintentionally). We should take version bumps more seriously (e.g. not merge them without some form of testing done or without cursory diff review between upstream versions), and it means we should take privileges that the merge bot provides more seriously too.
