From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/sshd: add mldsa44-ed25519 host key
Date: Sun, 01 Nov 2026 05:50:28 +0000
Message-ID: <581658.patch.77a6032e593a@nixpkgs.nixlore.dev>
In-Reply-To: <581658@nixpkgs.nixlore.dev>
References: <581658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581658/commits/77a6032e593ab70d04ebda08bcf31381248d69bf
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ssh/sshd.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 72702b605f3d..33ff36f47ca0 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -380,6 +380,10 @@ in
             type = "ed25519";
             path = "/etc/ssh/ssh_host_ed25519_key";
           }
+          {
+            type = "mldsa44-ed25519";
+            path = "/etc/ssh/ssh_host_mldsa44_ed25519_key";
+          }
         ];
         example = [
           {
