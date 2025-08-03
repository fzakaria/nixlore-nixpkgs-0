From: "Alex Lyon" <dev@arct.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/scx: add p2dq scheduler
Date: Sun, 03 Aug 2025 01:48:17 +0000
Message-ID: <430513.patch.453853ba4142@nixpkgs.nixlore.dev>
In-Reply-To: <430513@nixpkgs.nixlore.dev>
References: <430513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430513/commits/453853ba4142e5504b53935594d08ef2e53fe234
X-GitHub-Login: Arcterus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/scheduling/scx.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/scheduling/scx.nix b/nixos/modules/services/scheduling/scx.nix
index 7f92587f75e1..842145f81df5 100644
--- a/nixos/modules/services/scheduling/scx.nix
+++ b/nixos/modules/services/scheduling/scx.nix
@@ -47,6 +47,7 @@ in
         "scx_mitosis"
         "scx_nest"
         "scx_pair"
+        "scx_p2dq"
         "scx_qmap"
         "scx_rlfifo"
         "scx_rustland"
