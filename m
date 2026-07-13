From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llama-cpp: remove unnecessary argument
Date: Mon, 13 Jul 2026 13:41:53 +0000
Message-ID: <541453.patch.59b70cb47b93@nixpkgs.nixlore.dev>
In-Reply-To: <541453@nixpkgs.nixlore.dev>
References: <541453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541453/commits/59b70cb47b93c71836d971bd87b64d818de3dc38
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cb8b2d7ff4ceda0154df18c6c9511fba3d9fcf78)
---
 pkgs/by-name/ll/llama-cpp/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index ce1ae9e3c291..9c3dcf2fada7 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -36,7 +36,6 @@
   vulkanSupport ? false,
   rpcSupport ? false,
   openssl,
-  llama-cpp,
   shaderc,
   vulkan-headers,
   vulkan-loader,
