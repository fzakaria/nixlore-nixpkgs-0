From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] koboldcpp-metal: init at 1.124
Date: Wed, 01 Jul 2026 09:26:32 +0000
Message-ID: <537338.patch.50c7f5744264@nixpkgs.nixlore.dev>
In-Reply-To: <537338@nixpkgs.nixlore.dev>
References: <537338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537338/commits/50c7f5744264fbc5836bc621c39bcdefff3ba01d
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koboldcpp-metal/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)
 create mode 100644 pkgs/by-name/ko/koboldcpp-metal/package.nix

diff --git a/pkgs/by-name/ko/koboldcpp-metal/package.nix b/pkgs/by-name/ko/koboldcpp-metal/package.nix
new file mode 100644
index 000000000000..0821b5be20ad
--- /dev/null
+++ b/pkgs/by-name/ko/koboldcpp-metal/package.nix
@@ -0,0 +1,8 @@
+{ koboldcpp }:
+
+koboldcpp.override {
+  cublasSupport = false;
+  rocmSupport = false;
+  metalSupport = true;
+  vulkanSupport = false;
+}
