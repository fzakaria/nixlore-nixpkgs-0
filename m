From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] discord: add anish to maintainers
Date: Mon, 15 Jun 2026 21:15:02 +0000
Message-ID: <532084.patch.aad9424a8f05@nixpkgs.nixlore.dev>
In-Reply-To: <532084@nixpkgs.nixlore.dev>
References: <532084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532084/commits/aad9424a8f05ff1c2f0d6babf24af2715cc49252
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/discord/default.nix            | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index 31facadf34d7..03d5ebce8335 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -72,6 +72,7 @@ let
     license = lib.licenses.unfree;
     mainProgram = "discord";
     maintainers = with lib.maintainers; [
+      anish
       artturin
       _4evy
       infinidoge
