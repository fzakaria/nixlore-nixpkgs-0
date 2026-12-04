From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] nixos/tests/moodle: drop aanderse from maintainers
Date: Fri, 04 Dec 2026 21:39:31 +0000
Message-ID: <597674.patch.650d93980f02@nixpkgs.nixlore.dev>
In-Reply-To: <597674@nixpkgs.nixlore.dev>
References: <597674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597674/commits/650d93980f02de6a502970fe365b54873af46789
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/moodle.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/tests/moodle.nix b/nixos/tests/moodle.nix
index a9fd7e0a6dcf..0640485edde8 100644
--- a/nixos/tests/moodle.nix
+++ b/nixos/tests/moodle.nix
@@ -1,7 +1,6 @@
-{ lib, ... }:
+{ ... }:
 {
   name = "moodle";
-  meta.maintainers = [ lib.maintainers.aanderse ];
 
   nodes.machine =
     { ... }:
