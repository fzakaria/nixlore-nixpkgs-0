From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/31] emacs: remove unused function parameter from withPackages test
Date: Mon, 28 Sep 2026 02:02:42 +0000
Message-ID: <567720.patch.8e11d4b0d1c4@nixpkgs.nixlore.dev>
In-Reply-To: <567720@nixpkgs.nixlore.dev>
References: <567720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567720/commits/8e11d4b0d1c4754ecafc40ce50cb683a7ba6bf86
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/build-support/wrapper-test/default.nix         | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
index 09ba02c3aefb..7d85d6e9ca10 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
@@ -1,7 +1,6 @@
 {
   runCommand,
   emacs,
-  writeText,
   cowsay,
   replaceVars,
 }:
