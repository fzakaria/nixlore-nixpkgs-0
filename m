From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/zsync: add .editorconfig
Date: Wed, 15 Jul 2026 06:07:33 +0000
Message-ID: <542091.patch.8b63487a65a2@nixpkgs.nixlore.dev>
In-Reply-To: <542091@nixpkgs.nixlore.dev>
References: <542091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542091/commits/8b63487a65a23ab50c93fa1bba409b1ef020202a
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/zsync/.editorconfig | 5 +++++
 1 file changed, 5 insertions(+)
 create mode 100644 nixos/tests/zsync/.editorconfig

diff --git a/nixos/tests/zsync/.editorconfig b/nixos/tests/zsync/.editorconfig
new file mode 100644
index 000000000000..e639b6b050c4
--- /dev/null
+++ b/nixos/tests/zsync/.editorconfig
@@ -0,0 +1,5 @@
+[*.zsync]
+end_of_line = unset
+insert_final_newline = unset
+trim_trailing_whitespace = unset
+charset = unset
