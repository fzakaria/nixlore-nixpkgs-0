From: "Youser Nayme" <7685106-NeuralModder@users.noreply.gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] intel-media-driver{,-free}: enable `strictDeps` and `__structuredAttrs`
Date: Fri, 13 Nov 2026 13:12:57 +0000
Message-ID: <587674.patch.a86518ea1f44@nixpkgs.nixlore.dev>
In-Reply-To: <587674@nixpkgs.nixlore.dev>
References: <587674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587674/commits/a86518ea1f448dd3109577fbb6609a8a8ae662f2
X-GitHub-Login: NeuralModder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-media-driver/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/in/intel-media-driver/package.nix b/pkgs/by-name/in/intel-media-driver/package.nix
index 6878f3496aab..4a1bf09f46b4 100644
--- a/pkgs/by-name/in/intel-media-driver/package.nix
+++ b/pkgs/by-name/in/intel-media-driver/package.nix
@@ -20,6 +20,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "intel-media-driver";
   version = "26.3.5";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   outputs = [
     "out"
     "dev"
