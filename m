From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] doc/release-notes: announce awscli (v1) deprecation
Date: Tue, 01 Dec 2026 05:40:31 +0000
Message-ID: <595951.patch.1b68e995c276@nixpkgs.nixlore.dev>
In-Reply-To: <595951@nixpkgs.nixlore.dev>
References: <595951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595951/commits/1b68e995c276b43ccec2a256e3ee55efa19095bd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3336b381ce237af77df8708685f0256355ec1edf)
---
 doc/release-notes/rl-2611.section.md | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index c26c085fa554..3bde1c775aa4 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -485,6 +485,11 @@
 
 - All databases of the MySQL family – `mysql`, `mariadb` and `percona` – now provide a client-only package `client` sub-attribute. Use the `<dbname>.client` package if the server components are not needed. The main package continues to ship the client binaries as well.
 
+- `awscli` (AWS CLI v1) is deprecated and scheduled for removal in 27.05.
+  AWS CLI v1 [entered maintenance mode](https://aws.amazon.com/blogs/developer/cli-v1-maintenance-mode-announcement) on July 15, 2026 and reaches end-of-support on July 15, 2027.
+  Use `awscli2` (AWS CLI v2) instead.
+  `pacu` will be removed as well, unless upstream migrates off AWS CLI v1.
+
 - `mozc` has been split into `mozc`, `ibus-mozc` and `emacs-mozc`. The `ibus-mozc` package replaces the previous `ibus-engines.mozc` alias.
 
 - Package-URL (PURL, https://github.com/package-url/purl-spec) metadata identifier has been added for `fetchgit`, `fetchpypi`, `fetchFromGithub` fetchers and to `buildPerlPackage`.
