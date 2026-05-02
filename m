From: "Duane McKinney" <dmckinney@dabmi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] more ignore missing
Date: Sat, 02 May 2026 14:34:49 +0000
Message-ID: <515887.patch.65faad058701@nixpkgs.nixlore.dev>
In-Reply-To: <515887@nixpkgs.nixlore.dev>
References: <515887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515887/commits/65faad0587018754dad67a34b75dd885d0c66652
X-GitHub-Login: DewJunkie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/remote/citrix-workspace/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index 87ae95a228b9..e71c2e0ad357 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -345,6 +345,8 @@ stdenv.mkDerivation rec {
   autoPatchelfIgnoreMissingDeps = [
     "libwebkit2gtk-4.0.so.37"
     "libjavascriptcoregtk-4.0.so.18"
+    "libgpgme.so.11"
+    "libpugixml.so.1"
   ];
   # Null out hardcoded webkit bundle path so it falls back to LD_LIBRARY_PATH
   postFixup = ''
