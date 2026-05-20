From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] lib.fetchers.normalizeHash: remove unnecessary quotes
Date: Wed, 20 May 2026 02:11:27 +0000
Message-ID: <522121.patch.0466dc5b70f6@nixpkgs.nixlore.dev>
In-Reply-To: <522121@nixpkgs.nixlore.dev>
References: <522121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522121/commits/0466dc5b70f668101b03a5cca30bc99303403504
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fetchers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/fetchers.nix b/lib/fetchers.nix
index 87fc211676c2..a2abddf89de4 100644
--- a/lib/fetchers.nix
+++ b/lib/fetchers.nix
@@ -113,7 +113,7 @@ rec {
       inherit (commonH hashTypes) hashNames hashSet;
     in
     args:
-    if args ? "outputHash" then
+    if args ? outputHash then
       args
     else
       let
