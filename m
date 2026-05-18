From: "ash" <x-hv2j5m@keysmash.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] capacities: add keysmashes to maintainers
Date: Mon, 18 May 2026 13:52:47 +0000
Message-ID: <521582.patch.8ca5fab4f1cd@nixpkgs.nixlore.dev>
In-Reply-To: <521582@nixpkgs.nixlore.dev>
References: <521582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521582/commits/8ca5fab4f1cdef5c8fbb89ba082b5dd2dd022f35
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/capacities/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/capacities/package.nix b/pkgs/by-name/ca/capacities/package.nix
index bea891cc6fc1..65cafd476bb4 100644
--- a/pkgs/by-name/ca/capacities/package.nix
+++ b/pkgs/by-name/ca/capacities/package.nix
@@ -63,5 +63,6 @@ appimageTools.wrapType2 {
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     license = lib.licenses.unfree;
     mainProgram = "capacities";
+    maintainers = [ lib.maintainers.keysmashes ];
   };
 }
