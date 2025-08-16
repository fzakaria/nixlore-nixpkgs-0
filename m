From: "Enrico Fasoli" <enrico.fasoli1996@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-cpp-rocm: init at 6134
Date: Sat, 16 Aug 2025 08:50:11 +0000
Message-ID: <434180.patch.deffc741a8d9@nixpkgs.nixlore.dev>
In-Reply-To: <434180@nixpkgs.nixlore.dev>
References: <434180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434180/commits/deffc741a8d9261d853d22a19420f43ebc047f5f
X-GitHub-Login: fazo96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llama-cpp-rocm/package.nix | 3 +++
 1 file changed, 3 insertions(+)
 create mode 100644 pkgs/by-name/ll/llama-cpp-rocm/package.nix

diff --git a/pkgs/by-name/ll/llama-cpp-rocm/package.nix b/pkgs/by-name/ll/llama-cpp-rocm/package.nix
new file mode 100644
index 000000000000..a539c63b8203
--- /dev/null
+++ b/pkgs/by-name/ll/llama-cpp-rocm/package.nix
@@ -0,0 +1,3 @@
+{ llama-cpp }:
+
+llama-cpp.override { rocmSupport = true; }
