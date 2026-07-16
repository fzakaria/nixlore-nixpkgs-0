From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/readme: align with new commit convention
Date: Thu, 16 Jul 2026 17:26:35 +0000
Message-ID: <542656.patch.404c544b1ff1@nixpkgs.nixlore.dev>
In-Reply-To: <542656@nixpkgs.nixlore.dev>
References: <542656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542656/commits/404c544b1ff13ffbdd0e216d55644ae5a73e0e5f
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/README.md | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/doc/README.md b/doc/README.md
index 4b124deaa3ce..49ab93677d73 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -198,15 +198,15 @@ watermelon
 - If creating a commit purely for documentation changes, format the commit message in the following way:
 
   ```
-  doc: (documentation summary)
+  doc/component: (documentation summary)
 
   (Motivation for change, relevant links, additional information.)
   ```
 
   Examples:
 
-  * doc: update the kernel config documentation to use `nix-shell`
-  * doc: add information about `nix-update-script`
+  * doc/stdenv: update the kernel config documentation to use `nix-shell`
+  * doc/getting-started: add information about `nix-update-script`
 
     Closes #216321.
 
