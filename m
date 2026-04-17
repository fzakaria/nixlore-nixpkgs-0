From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vim: fix `addon-info.json` syntax
Date: Fri, 17 Apr 2026 10:08:32 +0000
Message-ID: <510842.patch.582e18b3e18a@nixpkgs.nixlore.dev>
In-Reply-To: <510842@nixpkgs.nixlore.dev>
References: <510842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510842/commits/582e18b3e18a7054cd46ba5ac092993fe9b0ffaa
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/vim2nix/src/addon-info.json       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vim2nix/src/addon-info.json b/pkgs/applications/editors/vim/plugins/non-generated/vim2nix/src/addon-info.json
index 93ca9bc129b5..e8b0b4957e63 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/vim2nix/src/addon-info.json
+++ b/pkgs/applications/editors/vim/plugins/non-generated/vim2nix/src/addon-info.json
@@ -1 +1 @@
-{'dependencies': {'vim-addon-manager': {}}}
+{"dependencies": {"vim-addon-manager": {}}}
