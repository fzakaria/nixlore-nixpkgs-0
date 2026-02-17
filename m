From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] kanidm_1_8: add EOL date
Date: Tue, 17 Feb 2026 04:54:32 +0000
Message-ID: <491283.patch.e041c481526d@nixpkgs.nixlore.dev>
In-Reply-To: <491283@nixpkgs.nixlore.dev>
References: <491283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491283/commits/e041c481526d030a520c841be2f15b62fc3ed736
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4971ccf5a7ea58e5351287dee62d41ff74589b1c)
---
 pkgs/servers/kanidm/1_8.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/kanidm/1_8.nix b/pkgs/servers/kanidm/1_8.nix
index f6b401d06c62..d6ddaba4ba09 100644
--- a/pkgs/servers/kanidm/1_8.nix
+++ b/pkgs/servers/kanidm/1_8.nix
@@ -2,4 +2,5 @@ import ./generic.nix {
   version = "1.8.6";
   hash = "sha256-+NZs8HHHmWGmlNNymIlbV7E28RiaGLmvtZkCWZJQvMk=";
   cargoHash = "sha256-NKCQRIxvWAT5saMO85noYZtm7h0OPFhWFqudvkQPYTE=";
+  eolDate = "2026-03-16";
 }
