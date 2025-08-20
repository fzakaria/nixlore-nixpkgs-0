From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beamPackages.livebook: add beam team
Date: Wed, 20 Aug 2025 20:44:58 +0000
Message-ID: <435390.patch.ecd64d0153bf@nixpkgs.nixlore.dev>
In-Reply-To: <435390@nixpkgs.nixlore.dev>
References: <435390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435390/commits/ecd64d0153bf2db6797a9ad057fe9e0ab7feda11
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/livebook/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/beam-modules/livebook/default.nix b/pkgs/development/beam-modules/livebook/default.nix
index a4ccd6695bcc..d23a3d9b09c3 100644
--- a/pkgs/development/beam-modules/livebook/default.nix
+++ b/pkgs/development/beam-modules/livebook/default.nix
@@ -57,5 +57,6 @@ beamPackages.mixRelease rec {
       scvalex
     ];
     platforms = lib.platforms.unix;
+    teams = [ lib.teams.beam ];
   };
 }
