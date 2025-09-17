From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uiua-unstable: 0.17.0-rc.1 -> 0.17.0-rc.2
Date: Wed, 17 Sep 2025 01:03:39 +0000
Message-ID: <443623.patch.e75e797a700c@nixpkgs.nixlore.dev>
In-Reply-To: <443623@nixpkgs.nixlore.dev>
References: <443623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443623/commits/e75e797a700c08aeccfb5f40eeda4be66bce8bcc
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/uiua-lang/uiua/blob/refs/tags/0.17.0-rc.2/changelog.md
Diff: https://github.com/uiua-lang/uiua/compare/0.17.0-rc.1...0.17.0-rc.2
---
 pkgs/by-name/ui/uiua/unstable.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ui/uiua/unstable.nix b/pkgs/by-name/ui/uiua/unstable.nix
index 4829d327ac1c..304c161d0c22 100644
--- a/pkgs/by-name/ui/uiua/unstable.nix
+++ b/pkgs/by-name/ui/uiua/unstable.nix
@@ -1,7 +1,7 @@
 rec {
-  version = "0.17.0-rc.1";
+  version = "0.17.0-rc.2";
   tag = version;
-  hash = "sha256-ITV8T3gfP52e8Wtikm5e68FS2Pyh+adOq/G7xpQ46GU=";
-  cargoHash = "sha256-K8hdkWKcMLw9ImdG0B/VhZV2j6bzMevrwQYEpUlGuzs=";
+  hash = "sha256-2EO1nlAMbBi+DAuxgnf7eUKYiyXDt2+0rxFXR520V0U=";
+  cargoHash = "sha256-uufkv/UIb6jlagercZvA6eOQ4Pu3ZHWRpnd0pQbX8vY=";
   updateScript = ./update-unstable.sh;
 }
