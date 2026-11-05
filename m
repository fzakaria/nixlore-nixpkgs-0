From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] doc/release-notes: announce awscli (v1) deprecation
Date: Thu, 05 Nov 2026 11:39:24 +0000
Message-ID: <583585.patch.3336b381ce23@nixpkgs.nixlore.dev>
In-Reply-To: <583585@nixpkgs.nixlore.dev>
References: <583585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583585/commits/3336b381ce237af77df8708685f0256355ec1edf
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index a8648037acd9..39728f2360d8 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -489,6 +489,11 @@
 
 - All databases of the MySQL family – `mysql`, `mariadb` and `percona` – now provide a client-only package `client` sub-attribute. Use the `<dbname>.client` package if the server components are not needed. The main package continues to ship the client binaries as well.
 
+- `awscli` (AWS CLI v1) is deprecated and scheduled for removal in 27.05.
+  AWS CLI v1 [entered maintenance mode](https://aws.amazon.com/blogs/developer/cli-v1-maintenance-mode-announcement) on July 15, 2026 and reaches end-of-support on July 15, 2027.
+  Use `awscli2` (AWS CLI v2) instead.
+  `pacu` will be removed as well, unless upstream migrates off AWS CLI v1.
+
 - `mozc` has been split into `mozc`, `ibus-mozc` and `emacs-mozc`. The `ibus-mozc` package replaces the previous `ibus-engines.mozc` alias.
 
 - Package-URL (PURL, https://github.com/package-url/purl-spec) metadata identifier has been added for `fetchgit`, `fetchpypi`, `fetchFromGithub` fetchers and to `buildPerlPackage`.
