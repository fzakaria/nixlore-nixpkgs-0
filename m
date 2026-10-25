From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gguf: init from library
Date: Sun, 25 Oct 2026 05:01:53 +0000
Message-ID: <578628.patch.ee4e7ac701f8@nixpkgs.nixlore.dev>
In-Reply-To: <578628@nixpkgs.nixlore.dev>
References: <578628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578628/commits/ee4e7ac701f880b01c21412151848a8519e57a78
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/gg/gguf/package.nix | 2 ++
 1 file changed, 2 insertions(+)
 create mode 100644 pkgs/by-name/gg/gguf/package.nix

diff --git a/pkgs/by-name/gg/gguf/package.nix b/pkgs/by-name/gg/gguf/package.nix
new file mode 100644
index 000000000000..08c606bc4ddf
--- /dev/null
+++ b/pkgs/by-name/gg/gguf/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.gguf
