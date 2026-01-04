From: "Manuel Transfeld" <auipga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmstudio 0.3.35.1 -> 0.3.36.1
Date: Sun, 04 Jan 2026 15:23:37 +0000
Message-ID: <476878.patch.60c2eb24f2f4@nixpkgs.nixlore.dev>
In-Reply-To: <476878@nixpkgs.nixlore.dev>
References: <476878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476878/commits/60c2eb24f2f424baaad6cbfd36806e92e55a1f7d
X-GitHub-Login: auipga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lmstudio/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lm/lmstudio/package.nix b/pkgs/by-name/lm/lmstudio/package.nix
index f2e1f97a9952..1c31c94b4671 100644
--- a/pkgs/by-name/lm/lmstudio/package.nix
+++ b/pkgs/by-name/lm/lmstudio/package.nix
@@ -7,10 +7,10 @@
 let
   pname = "lmstudio";
 
-  version_aarch64-darwin = "0.3.35-1";
-  hash_aarch64-darwin = "sha256-iyWioENma74zWkSa+TX/P7vDByz/F8FzY+D9TC2wU6M=";
-  version_x86_64-linux = "0.3.35-1";
-  hash_x86_64-linux = "sha256-rZv5jpH/E7XuodJvFFfI18S+0ku7QZVR1cv/SEA4CVM=";
+  version_aarch64-darwin = "0.3.36-1";
+  hash_aarch64-darwin = lib.fakeHash;
+  version_x86_64-linux = "0.3.36-1";
+  hash_x86_64-linux = "sha256-Yw1BAQ9oKvKxhQI4WwShRn+uIpcHJUhCzH6pY141EaU=";
 
   meta = {
     description = "LM Studio is an easy to use desktop app for experimenting with local and open-source Large Language Models (LLMs)";
