From: "Egor Konovalov" <egor.konovalov@vmssoftware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anki: update links to the nixpkgs' source
Date: Tue, 13 Jan 2026 07:54:51 +0000
Message-ID: <479607.patch.f38739d5e2fb@nixpkgs.nixlore.dev>
In-Reply-To: <479607@nixpkgs.nixlore.dev>
References: <479607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479607/commits/f38739d5e2fb4024d5904a8ea39e4a95f6b9c5bb
X-GitHub-Login: egorkonovalov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/with-addons.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/an/anki/with-addons.nix b/pkgs/by-name/an/anki/with-addons.nix
index f7fae980349a..f86018341fb4 100644
--- a/pkgs/by-name/an/anki/with-addons.nix
+++ b/pkgs/by-name/an/anki/with-addons.nix
@@ -64,8 +64,8 @@ let
             dialog,
             "NixOS Info",
             ("These add-ons are managed by NixOS.<br>"
-             "See <a href='https://github.com/NixOS/nixpkgs/tree/master/pkgs/games/anki/with-addons.nix'>"
-             "github.com/NixOS/nixpkgs/tree/master/pkgs/games/anki/with-addons.nix</a>")
+             "See <a href='https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/an/anki/with-addons.nix'>"
+             "github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/an/anki/with-addons.nix</a>")
           )
 
         def addon_tried_to_write_config(module: str, conf: dict) -> None:
@@ -73,8 +73,8 @@ let
             QMessageBox.Icon.Warning,
             "NixOS Info",
             (f"The add-on module: \"{module}\" tried to update its config.<br>"
-              "See <a href='https://github.com/NixOS/nixpkgs/tree/master/pkgs/games/anki/with-addons.nix'>"
-              "github.com/NixOS/nixpkgs/tree/master/pkgs/games/anki/with-addons.nix</a>"
+              "See <a href='https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/an/anki/with-addons.nix'>"
+              "github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/an/anki/with-addons.nix</a>"
               " for how to configure add-ons managed by NixOS.")
           )
           message_box.setDetailedText(json.dumps(conf))
