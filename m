From: "royce-c" <114127058+royce-c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.switchTest: fix typo in unit name
Date: Tue, 27 Oct 2026 23:20:34 +0000
Message-ID: <579844.patch.a1b8fec85349@nixpkgs.nixlore.dev>
In-Reply-To: <579844@nixpkgs.nixlore.dev>
References: <579844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579844/commits/a1b8fec8534901434cae26b08c02521cfe5e2131
X-GitHub-Login: royce-c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/switch-test.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
index db96ce42d35b..0b3888ef779c 100644
--- a/nixos/tests/switch-test.nix
+++ b/nixos/tests/switch-test.nix
@@ -1792,7 +1792,7 @@ in
           assert_lacks(out, "\nrestarting the following units:")
           assert_lacks(out, "\nstarting the following units:")
           assert_lacks(out, "the following new units were started:")
-          machine.fail("systemctl is-active test-service.servce")  # target was restarted
+          machine.fail("systemctl is-active test-service.service")  # target was restarted
 
           # Remove the target by switching to the old specialisation
           out = switch_to_specialisation("${machine}", "timerModified")
