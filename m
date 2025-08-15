From: "Mats" <mats@mats.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.curl-cffi: link to correct curl-impersonate lib
Date: Fri, 15 Aug 2025 16:13:37 +0000
Message-ID: <434011.patch.a46c3bdaafc1@nixpkgs.nixlore.dev>
In-Reply-To: <434011@nixpkgs.nixlore.dev>
References: <434011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434011/commits/a46c3bdaafc1e19dad5366b07c6194e996894827
X-GitHub-Login: Myaats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/curl-cffi/use-system-libs.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/curl-cffi/use-system-libs.patch b/pkgs/development/python-modules/curl-cffi/use-system-libs.patch
index 1d044873e461..3dcec2e14c7c 100644
--- a/pkgs/development/python-modules/curl-cffi/use-system-libs.patch
+++ b/pkgs/development/python-modules/curl-cffi/use-system-libs.patch
@@ -17,7 +17,7 @@ index b705a0d..9bfcaab 100644
 -    libraries=get_curl_libraries(),
 -    extra_objects=get_curl_archives(),
 -    library_dirs=[arch["libdir"]],
-+    libraries=["curl-impersonate-chrome"],
++    libraries=["curl-impersonate"],
      source_extension=".c",
      include_dirs=[
          str(root_dir / "include"),
