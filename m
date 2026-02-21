From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reaper: add pancaek as maintainer
Date: Sat, 21 Feb 2026 22:55:09 +0000
Message-ID: <492880.patch.690ab0241997@nixpkgs.nixlore.dev>
In-Reply-To: <492880@nixpkgs.nixlore.dev>
References: <492880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492880/commits/690ab0241997acaf3bb5e542dbea7651b94fa218
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/reaper/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
index c5d26cd14a66..f9aa9c076678 100644
--- a/pkgs/applications/audio/reaper/default.nix
+++ b/pkgs/applications/audio/reaper/default.nix
@@ -150,6 +150,7 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [
       ilian
       viraptor
+      pancaek
     ];
   };
 }
