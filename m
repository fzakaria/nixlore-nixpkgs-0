From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/77] buck2: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:58:46 +0000
Message-ID: <541166.patch.8671773f43a8@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/8671773f43a8634176c3d8096d17962ae57eb0f0
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buck2/update.nu | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/bu/buck2/update.nu b/pkgs/by-name/bu/buck2/update.nu
index dd43e7b834b6..57188e797bee 100755
--- a/pkgs/by-name/bu/buck2/update.nu
+++ b/pkgs/by-name/bu/buck2/update.nu
@@ -5,7 +5,6 @@
 
 const ARCHES = [
   { name: "x86_64-linux", target: "x86_64-unknown-linux-gnu" },
-  { name: "x86_64-darwin", target: "x86_64-apple-darwin" },
   { name: "aarch64-linux", target: "aarch64-unknown-linux-gnu" },
   { name: "aarch64-darwin", target: "aarch64-apple-darwin" },
 ];
