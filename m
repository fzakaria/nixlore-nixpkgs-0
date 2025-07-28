From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] web-apps/komga: add tebriel to maintainers
Date: Mon, 28 Jul 2025 22:24:25 +0000
Message-ID: <429206.patch.5983d4bed37f@nixpkgs.nixlore.dev>
In-Reply-To: <429206@nixpkgs.nixlore.dev>
References: <429206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429206/commits/5983d4bed37f3171c0cf247cae015f8860282de4
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/komga.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/komga.nix b/nixos/modules/services/web-apps/komga.nix
index bca9d167ac49..eac2e0a23ecb 100644
--- a/nixos/modules/services/web-apps/komga.nix
+++ b/nixos/modules/services/web-apps/komga.nix
@@ -166,5 +166,8 @@ in
       };
     };
 
-  meta.maintainers = with maintainers; [ govanify ];
+  meta.maintainers = with maintainers; [
+    govanify
+    tebriel
+  ];
 }
