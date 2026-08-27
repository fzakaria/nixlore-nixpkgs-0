From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ci: allow removing my request for review manually
Date: Thu, 27 Aug 2026 08:13:00 +0000
Message-ID: <556955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556955
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When CI requests me for review, I might opt to not review this PR at all. In these cases I sometimes remove my request for review to make it crystal clear that there is no intent from my side to provide a review. I usually unsubscribe from the PR at the same time.

Unfortunately CI will request my review again very quickly, which will also subscribe me to the PR again. Very annoying.

It should be easy enough to consider removals of review requests when processing them and not add them again. Possibly only if a user removed their own request, not those from others.

cc @NixOS/nixpkgs-ci

---
GitHub: https://github.com/NixOS/nixpkgs/issues/556955
