From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/31] emacs: add metadata to with-packages.el to make package-lint happy
Date: Mon, 28 Sep 2026 02:02:49 +0000
Message-ID: <567720.patch.804b4351ec56@nixpkgs.nixlore.dev>
In-Reply-To: <567720@nixpkgs.nixlore.dev>
References: <567720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567720/commits/804b4351ec56d51ff6c64e5b2f8e75529bfdd44d
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/build-support/wrapper-test/with-packages.el     | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
index 9df059d8228e..1e8244d8e89f 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
@@ -1,5 +1,13 @@
 ;;; with-packages.el --- Utils and ERT tests for withPackages  -*- lexical-binding: t; -*-
 
+;; Version: 0.1.0
+;; Package-Requires: ((emacs "29.1"))
+;; URL: https://example.com
+
+;;; Commentary:
+
+;; Utils and ERT tests for emacs.pkgs.withPackages.
+
 ;;; Code:
 
 (require 'ert)
