From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CONTRIBUTING.md: clarify when to use staging-nixos
Date: Fri, 25 Sep 2026 20:05:59 +0000
Message-ID: <566940.patch.cb05a63e8584@nixpkgs.nixlore.dev>
In-Reply-To: <566940@nixpkgs.nixlore.dev>
References: <566940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566940/commits/cb05a63e8584e596c5747f368669e7c7ff3615aa
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 CONTRIBUTING.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index 0f2a7edc5621..bee2e5675ea8 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -506,9 +506,9 @@ These PRs go to `staging-nixos`, see [the next section for more context](#change
 Changes causing a rebuild of all NixOS tests get a special [`10.rebuild-nixos-tests`](https://github.com/NixOS/nixpkgs/issues?q=state%3Aopen%20label%3A10.rebuild-nixos-tests) label.
 These changes pose a significant impact on the build infrastructure.
 
-Hence, these PRs should either target a `staging`-branch or `staging-nixos`-branch, provided one of following conditions applies:
+Hence, these PRs should target the `staging-nixos` branch, provided one of the following conditions applies:
 
-* The label `10.rebuild-nixos-tests` is set, or
+* The label `10.rebuild-nixos-tests` is set (but there is no mass rebuild per [the previous section][mass-rebuild], in which case use `staging`), or
 * The PR is a change affecting the Linux kernel.
 
 The branch gets merged whenever mainline kernel updates or critical security fixes land on the branch.
