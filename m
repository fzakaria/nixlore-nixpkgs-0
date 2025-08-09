From: "Peter H. Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llama-cpp-vulkan: init at 6123
Date: Sat, 09 Aug 2025 21:00:12 +0000
Message-ID: <432350.patch.58d9978d6851@nixpkgs.nixlore.dev>
In-Reply-To: <432350@nixpkgs.nixlore.dev>
References: <432350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432350/commits/58d9978d685190d592bd835cd2c7941a85978128
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llama-cpp-vulkan/package.nix | 3 +++
 1 file changed, 3 insertions(+)
 create mode 100644 pkgs/by-name/ll/llama-cpp-vulkan/package.nix

diff --git a/pkgs/by-name/ll/llama-cpp-vulkan/package.nix b/pkgs/by-name/ll/llama-cpp-vulkan/package.nix
new file mode 100644
index 000000000000..39ff8a5dfdfd
--- /dev/null
+++ b/pkgs/by-name/ll/llama-cpp-vulkan/package.nix
@@ -0,0 +1,3 @@
+{ llama-cpp }:
+
+llama-cpp.override { vulkanSupport = true; }
