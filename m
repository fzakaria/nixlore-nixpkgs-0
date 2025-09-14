From: "S0AndS0" <strangerthanbland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] prettier: Add documentation stub for plugins
Date: Sun, 14 Sep 2025 16:36:30 +0000
Message-ID: <442943.patch.6dd500ec8f04@nixpkgs.nixlore.dev>
In-Reply-To: <442943@nixpkgs.nixlore.dev>
References: <442943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442943/commits/6dd500ec8f0479759617097dd78044dd23d3f21d
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prettier/README.md | 3 +++
 1 file changed, 3 insertions(+)
 create mode 100644 pkgs/by-name/pr/prettier/README.md

diff --git a/pkgs/by-name/pr/prettier/README.md b/pkgs/by-name/pr/prettier/README.md
new file mode 100644
index 000000000000..f8f7afb40efb
--- /dev/null
+++ b/pkgs/by-name/pr/prettier/README.md
@@ -0,0 +1,3 @@
+Directory structure for plugins shall mirror GitHub repository paths, check
+`./plugins/default.nix` for how these paths are mapped to a flatten attribute
+set for consumption by Prettier package.
