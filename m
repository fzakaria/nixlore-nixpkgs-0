From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs: replace systemd dependency with systemdMinimal
Date: Sat, 22 Aug 2026 00:17:55 +0000
Message-ID: <555253.patch.bfb42b90b86a@nixpkgs.nixlore.dev>
In-Reply-To: <555253@nixpkgs.nixlore.dev>
References: <555253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555253/commits/bfb42b90b86aa629c303f7ae3beaf3c70ccd251c
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/zfs/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
index ea017985f78e..512fdcfaf873 100644
--- a/pkgs/os-specific/linux/zfs/generic.nix
+++ b/pkgs/os-specific/linux/zfs/generic.nix
@@ -24,7 +24,7 @@ let
       gawk,
       gnugrep,
       gnused,
-      systemd,
+      systemdMinimal,
       smartmontools,
       enableMail ? false,
       sysstat,
@@ -136,7 +136,7 @@ let
                  gawk
                  gnused
                  gnugrep
-                 systemd
+                 systemdMinimal
                ]
              }"
 
