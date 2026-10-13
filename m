From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renode-unstable: 1.17.0-unstable-2026-10-02 -> 1.17.0-unstable-2026-10-12
Date: Tue, 13 Oct 2026 20:59:49 +0000
Message-ID: <573767.patch.fcfc72cc716c@nixpkgs.nixlore.dev>
In-Reply-To: <573767@nixpkgs.nixlore.dev>
References: <573767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573767/commits/fcfc72cc716c4b9be5c420ea4c42bb7913387a73
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renode-unstable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/renode-unstable/package.nix b/pkgs/by-name/re/renode-unstable/package.nix
index dadf1892eaed..3f4fb77237cd 100644
--- a/pkgs/by-name/re/renode-unstable/package.nix
+++ b/pkgs/by-name/re/renode-unstable/package.nix
@@ -12,13 +12,13 @@ in
 renode.overrideAttrs (
   finalAttrs: old: {
     pname = "renode-unstable";
-    version = "1.17.0-unstable-2026-10-02";
+    version = "1.17.0-unstable-2026-10-12";
 
     src = fetchFromGitHub {
       owner = "renode";
       repo = "renode";
-      rev = "b039ed10ea66198afd6f68f2ec5a041e76e5e1dc";
-      hash = "sha256-ico2g1YOPfM0wdKosUf1ul+u8JBA+N8qFHij57cmS34=";
+      rev = "59f8f5d0b1efdbacf1800dbef55fc1959c9a4cc8";
+      hash = "sha256-XllgBdr2Aqq+SU5mYf6LhELNpHVM1JrkeWL6kQy0x0g=";
       fetchSubmodules = true;
     };
 
