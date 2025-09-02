From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mpdris2: reword `propagatedBuildInputs` as `dependencies`
Date: Tue, 02 Sep 2025 06:55:04 +0000
Message-ID: <439442.patch.6d5fec5fdd5c@nixpkgs.nixlore.dev>
In-Reply-To: <439442@nixpkgs.nixlore.dev>
References: <439442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439442/commits/6d5fec5fdd5cc52b372806eb86cb21157cd6cb40
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpdris2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpdris2/package.nix b/pkgs/by-name/mp/mpdris2/package.nix
index 0c36afcac719..1c9f86d267f6 100644
--- a/pkgs/by-name/mp/mpdris2/package.nix
+++ b/pkgs/by-name/mp/mpdris2/package.nix
@@ -40,7 +40,7 @@ python3Packages.buildPythonApplication rec {
     libnotify
   ];
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     dbus-python
     mpd2
     mutagen
