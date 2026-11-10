From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] postgresql_15: 15.19 -> 15.20
Date: Tue, 10 Nov 2026 08:41:55 +0000
Message-ID: <586000.patch.77401827081d@nixpkgs.nixlore.dev>
In-Reply-To: <586000@nixpkgs.nixlore.dev>
References: <586000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586000/commits/77401827081d715a995487b39f4048ce7bafa9d6
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/15.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/15.nix b/pkgs/servers/sql/postgresql/15.nix
index b26a89a2c36a..dc922d13752b 100644
--- a/pkgs/servers/sql/postgresql/15.nix
+++ b/pkgs/servers/sql/postgresql/15.nix
@@ -1,7 +1,7 @@
 {
-  version = "15.19";
-  rev = "refs/tags/REL_15_19";
-  hash = "sha256-y5QarcJSMifu+ctjsQOdG/Njo9KvFvIgncBJBjCVG3Y=";
+  version = "15.20";
+  rev = "6a84c5137e820f46f0123276f546eec5b9a56e70";
+  hash = "sha256-1Ovoo3TVGWYGc97gatchDXZLjtJ8vx096d8sev7fgFo=";
   muslPatches = {
     dont-use-locale-a = {
       url = "https://git.alpinelinux.org/aports/plain/main/postgresql15/dont-use-locale-a-on-musl.patch?id=f424e934e6d076c4ae065ce45e734aa283eecb9c";
