From: "drafolin" <derg@drafolin.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] teamspeak6-client: added drafolin to maintainers list
Date: Thu, 23 Oct 2025 18:26:23 +0000
Message-ID: <454985.patch.b72e3b389d0b@nixpkgs.nixlore.dev>
In-Reply-To: <454985@nixpkgs.nixlore.dev>
References: <454985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454985/commits/b72e3b389d0be6c32fc25c69e7f202ca590f5b07
X-GitHub-Login: drafolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/teamspeak6-client/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/te/teamspeak6-client/package.nix b/pkgs/by-name/te/teamspeak6-client/package.nix
index 582f2a470e40..fb7ca2a4be55 100644
--- a/pkgs/by-name/te/teamspeak6-client/package.nix
+++ b/pkgs/by-name/te/teamspeak6-client/package.nix
@@ -119,6 +119,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     license = lib.licenses.teamspeak;
     mainProgram = "TeamSpeak";
     maintainers = with lib.maintainers; [
+      drafolin
       gepbird
       jojosch
     ];
