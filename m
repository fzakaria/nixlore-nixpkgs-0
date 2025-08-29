From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anki: 25.07.5 -> 25.08b5
Date: Fri, 29 Aug 2025 09:10:06 +0000
Message-ID: <438184.patch.22ac0f33e4ff@nixpkgs.nixlore.dev>
In-Reply-To: <438184@nixpkgs.nixlore.dev>
References: <438184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438184/commits/22ac0f33e4ff405b188a321cf8dcca575a77d4e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/anki/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
index 1f0ac2e22982..e92d5fd6a9af 100644
--- a/pkgs/games/anki/default.nix
+++ b/pkgs/games/anki/default.nix
@@ -34,11 +34,11 @@ let
   yarn-berry = yarn-berry_4;
 
   pname = "anki";
-  version = "25.07.5";
+  version = "25.08b5";
   rev = "7172b2d26684c7ef9d10e249bd43dc5bf73ae00c";
 
-  srcHash = "sha256-nWxRr55Hm40V3Ijw+WetBKNoreLpcvRscgbOZa0REcY=";
-  cargoHash = "sha256-H/xwPPL6VupSZGLPEThhoeMcg12FvAX3fmNM6zYfqRQ=";
+  srcHash = "sha256-sc+AuHOv3QTOSeXg67BxUd45v5DdAye4TfEZD0HOGJI=";
+  cargoHash = "sha256-nzkHtw9e6Wuo0l/oYxKzlafFhauBI+1zZvUuhgI2O/s=";
   yarnHash = "sha256-adHnV345oDm20R8zGdEiEW+8/mTQAz4oxraybRfmwew=";
   pythonDeps = map (meta: {
     url = meta.url;
