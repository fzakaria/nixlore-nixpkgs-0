From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] koboldcpp-cuda: init at 1.124
Date: Wed, 01 Jul 2026 09:26:30 +0000
Message-ID: <537338.patch.3d3d5625109d@nixpkgs.nixlore.dev>
In-Reply-To: <537338@nixpkgs.nixlore.dev>
References: <537338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537338/commits/3d3d5625109d77de9bcb8582196a1fcd3a78f02a
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koboldcpp-cuda/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)
 create mode 100644 pkgs/by-name/ko/koboldcpp-cuda/package.nix

diff --git a/pkgs/by-name/ko/koboldcpp-cuda/package.nix b/pkgs/by-name/ko/koboldcpp-cuda/package.nix
new file mode 100644
index 000000000000..29dc4377a629
--- /dev/null
+++ b/pkgs/by-name/ko/koboldcpp-cuda/package.nix
@@ -0,0 +1,7 @@
+{ koboldcpp }:
+
+koboldcpp.override {
+  cublasSupport = true;
+  rocmSupport = false;
+  vulkanSupport = false;
+}
