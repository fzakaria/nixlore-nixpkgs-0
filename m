From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] rsync: meta: add changelog
Date: Fri, 24 Jul 2026 21:29:49 +0000
Message-ID: <545398.patch.8b9d794a860c@nixpkgs.nixlore.dev>
In-Reply-To: <545398@nixpkgs.nixlore.dev>
References: <545398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545398/commits/8b9d794a860cdda49a60c552294fdd4279b9fe6c
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsync/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rs/rsync/package.nix b/pkgs/by-name/rs/rsync/package.nix
index 4a067d7d21f2..a39a47765b4d 100644
--- a/pkgs/by-name/rs/rsync/package.nix
+++ b/pkgs/by-name/rs/rsync/package.nix
@@ -115,6 +115,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Fast incremental file transfer utility";
     homepage = "https://rsync.samba.org/";
+    changelog = "https://download.samba.org/pub/rsync/NEWS#${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     mainProgram = "rsync";
     maintainers = [
