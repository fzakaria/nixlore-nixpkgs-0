From: "carschandler" <92899389+carschandler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] livekit-cli: add faukah, carschandler to maintainers
Date: Thu, 02 Apr 2026 16:13:03 +0000
Message-ID: <506053.patch.964fc08d185d@nixpkgs.nixlore.dev>
In-Reply-To: <506053@nixpkgs.nixlore.dev>
References: <506053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506053/commits/964fc08d185d9b5ef08f9e850444b7b90af0bbf4
X-GitHub-Login: carschandler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livekit-cli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/livekit-cli/package.nix b/pkgs/by-name/li/livekit-cli/package.nix
index a7778a7df4f5..e6fc5b19e695 100644
--- a/pkgs/by-name/li/livekit-cli/package.nix
+++ b/pkgs/by-name/li/livekit-cli/package.nix
@@ -30,6 +30,8 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       mgdelacroix
+      faukah
+      carschandler
     ];
     mainProgram = "lk";
   };
