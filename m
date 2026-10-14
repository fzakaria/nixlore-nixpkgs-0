From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pfcpsim: 1.5.6 -> 1.5.8
Date: Wed, 14 Oct 2026 16:12:08 +0000
Message-ID: <574049.patch.35f4d8c5cdcc@nixpkgs.nixlore.dev>
In-Reply-To: <574049@nixpkgs.nixlore.dev>
References: <574049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574049/commits/35f4d8c5cdcc681a581ff0bbb29a356ccda8ee8a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pf/pfcpsim/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pf/pfcpsim/package.nix b/pkgs/by-name/pf/pfcpsim/package.nix
index a6060adb285b..0ca316481ac0 100644
--- a/pkgs/by-name/pf/pfcpsim/package.nix
+++ b/pkgs/by-name/pf/pfcpsim/package.nix
@@ -5,17 +5,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "pfcpsim";
-  version = "1.5.6";
+  version = "1.5.8";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "omec-project";
     repo = "pfcpsim";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MhZKtYs/Y6C93ALecfN0H44/JTXyGmd4LRnhZ4O7jws=";
+    hash = "sha256-au2Q5FfyMKuHc1bFVKnpB87rMlhTH1U+R+d0Fw4s2iQ=";
   };
 
-  vendorHash = "sha256-Qm/Ca/EskbJfQdgxxSGk0TL2pgKU60ueiFjMQEAqCJ0=";
+  vendorHash = "sha256-QQDtIey1NDNxf4JnXpzXNXlsEARTq6rAaBiXdWophU4=";
 
   # Fuzzing cannot be performed without user plane function (upf)
   checkFlags = [ "-skip=^Fuzz$" ];
