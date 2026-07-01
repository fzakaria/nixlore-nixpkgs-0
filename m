From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] koboldcpp-vulkan: init at 1.124
Date: Wed, 01 Jul 2026 09:26:31 +0000
Message-ID: <537338.patch.027debcf3ef8@nixpkgs.nixlore.dev>
In-Reply-To: <537338@nixpkgs.nixlore.dev>
References: <537338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537338/commits/027debcf3ef8f6c90091af873cf3eb41d44c27c5
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koboldcpp-vulkan/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)
 create mode 100644 pkgs/by-name/ko/koboldcpp-vulkan/package.nix

diff --git a/pkgs/by-name/ko/koboldcpp-vulkan/package.nix b/pkgs/by-name/ko/koboldcpp-vulkan/package.nix
new file mode 100644
index 000000000000..23087dc98e31
--- /dev/null
+++ b/pkgs/by-name/ko/koboldcpp-vulkan/package.nix
@@ -0,0 +1,7 @@
+{ koboldcpp }:
+
+koboldcpp.override {
+  cublasSupport = false;
+  rocmSupport = false;
+  vulkanSupport = true;
+}
