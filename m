From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] nixos-vars: Explicitly set Python styling parameters
Date: Wed, 29 Jul 2026 18:51:15 +0000
Message-ID: <547171.patch.40710777a110@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/40710777a1105e5f35e1751742f1e6a334ba5f86
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 pkgs/by-name/ni/nixos-vars/.editorconfig | 5 +++++
 1 file changed, 5 insertions(+)
 create mode 100644 pkgs/by-name/ni/nixos-vars/.editorconfig

diff --git a/pkgs/by-name/ni/nixos-vars/.editorconfig b/pkgs/by-name/ni/nixos-vars/.editorconfig
new file mode 100644
index 000000000000..2a116ffb6623
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/.editorconfig
@@ -0,0 +1,5 @@
+root = true
+
+[*.py]
+indent_style = tab
+indent_size = 2
