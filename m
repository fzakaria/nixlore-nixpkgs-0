From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sing-box: 1.12.24 -> 1.12.25
Date: Sun, 15 Mar 2026 13:49:19 +0000
Message-ID: <500070.patch.0ce640616104@nixpkgs.nixlore.dev>
In-Reply-To: <500070@nixpkgs.nixlore.dev>
References: <500070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500070/commits/0ce640616104a9f4f264c262ec57df2dbe82d4af
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: unstable has advanced to 1.13
---
 pkgs/by-name/si/sing-box/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sing-box/package.nix b/pkgs/by-name/si/sing-box/package.nix
index 90d45be6b445..af9d76de44bf 100644
--- a/pkgs/by-name/si/sing-box/package.nix
+++ b/pkgs/by-name/si/sing-box/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "sing-box";
-  version = "1.12.24";
+  version = "1.12.25";
 
   src = fetchFromGitHub {
     owner = "SagerNet";
     repo = "sing-box";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iayRbt1uy8NF77znYazYX5mPQ15JcmdKrFFLCN8DXWM=";
+    hash = "sha256-ouuN0Yb7GN1CpDzL6mz1kET/Sq37vLnwoqEUXBK9c6Y=";
   };
 
-  vendorHash = "sha256-X7pZkABIlDDouXP0kkT6rDJqXHNS15P7jMq6/EHe0ao=";
+  vendorHash = "sha256-2NIAsUsG+9i/aCZ1Vrw92T2F98PfvqG5HEvgSX8xsvw=";
 
   tags = [
     "with_quic"
