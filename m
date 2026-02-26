From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.trivial.flip: fix type docs
Date: Thu, 26 Feb 2026 09:41:07 +0000
Message-ID: <494307.patch.3e1d4021f629@nixpkgs.nixlore.dev>
In-Reply-To: <494307@nixpkgs.nixlore.dev>
References: <494307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494307/commits/3e1d4021f6294a33b9920b0501aa57f481ba9f61
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIUC, they were wrong.
---
 lib/trivial.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index f351fb572fbc..cc0a66b9a50f 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -333,7 +333,7 @@ in
     # Type
 
     ```
-    flip :: (a -> b -> c) -> (b -> a -> c)
+    flip :: (f -> a -> b) -> (f -> b -> a)
     ```
 
     # Examples
