From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/77] yandex-cloud: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:41 +0000
Message-ID: <541166.patch.477f76c9bb5b@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/477f76c9bb5b970ba1332161d33cd5d3cca3e9c9
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yandex-cloud/update.py | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ya/yandex-cloud/update.py b/pkgs/by-name/ya/yandex-cloud/update.py
index d6309118bf92..53d4555f061a 100644
--- a/pkgs/by-name/ya/yandex-cloud/update.py
+++ b/pkgs/by-name/ya/yandex-cloud/update.py
@@ -14,7 +14,6 @@ systems = [
     ("aarch64", "darwin"),
     ("aarch64", "linux"),
     ("i686", "linux"),
-    ("x86_64", "darwin"),
     ("x86_64", "linux"),
 ]
 
