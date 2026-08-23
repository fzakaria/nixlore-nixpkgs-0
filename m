From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-cpp-cuda: init from llama-cpp
Date: Sun, 23 Aug 2026 19:31:57 +0000
Message-ID: <555832.patch.58f46ecde0c6@nixpkgs.nixlore.dev>
In-Reply-To: <555832@nixpkgs.nixlore.dev>
References: <555832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555832/commits/58f46ecde0c61fed1ae408d70b2b287427b6b339
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Override from llama-cpp

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ll/llama-cpp-cuda/package.nix | 3 +++
 1 file changed, 3 insertions(+)
 create mode 100644 pkgs/by-name/ll/llama-cpp-cuda/package.nix

diff --git a/pkgs/by-name/ll/llama-cpp-cuda/package.nix b/pkgs/by-name/ll/llama-cpp-cuda/package.nix
new file mode 100644
index 000000000000..e39b9a68b407
--- /dev/null
+++ b/pkgs/by-name/ll/llama-cpp-cuda/package.nix
@@ -0,0 +1,3 @@
+{ llama-cpp }:
+
+llama-cpp.override { cudaSupport = true; }
