From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] test ideas
Date: Fri, 09 Oct 2026 09:19:22 +0000
Message-ID: <572067.patch.d9f4167d5fc0@nixpkgs.nixlore.dev>
In-Reply-To: <572067@nixpkgs.nixlore.dev>
References: <572067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572067/commits/d9f4167d5fc0118cbb014cc34ff01600b98ba823
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 0b5eb1d2a744..f7146d87562f 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -196,6 +196,11 @@ checkConfigError "attribute 'age' in selection path 'config.people.alice.age' no
 # record optional field with definition
 checkConfigOutput '^27$' config.people.mike.age ./declare-record-optional-field.nix ./define-record-mike.nix
 
+#TODO:
+# - test empty definitions
+# - test neseted records
+# - test nested optional records
+# - etc?
 
 
 if false; then
