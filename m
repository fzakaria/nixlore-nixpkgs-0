From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/libvirt: none firewall backend
Date: Fri, 24 Apr 2026 00:49:53 +0000
Message-ID: <512950.patch.a4788a7d56a3@nixpkgs.nixlore.dev>
In-Reply-To: <512950@nixpkgs.nixlore.dev>
References: <512950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512950/commits/a4788a7d56a30d8d9557ab04cde6acffca43f865
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/libvirtd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index ae854ac37cd9..148c9e5dc0ed 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -385,6 +385,7 @@ in
 
     firewallBackend = mkOption {
       type = types.enum [
+        "none"
         "iptables"
         "nftables"
       ];
