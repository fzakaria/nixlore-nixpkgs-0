From: "Cryolitia PukNgae" <Cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] geekbench6: add riscv64-linux
Date: Sun, 24 May 2026 08:02:41 +0000
Message-ID: <523562.patch.fd3875b5e44f@nixpkgs.nixlore.dev>
In-Reply-To: <523562@nixpkgs.nixlore.dev>
References: <523562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523562/commits/fd3875b5e44f022185bc7f7edc96e7813dc003d4
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geekbench/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ge/geekbench/package.nix b/pkgs/by-name/ge/geekbench/package.nix
index becd43e94d3c..e351e85219e2 100644
--- a/pkgs/by-name/ge/geekbench/package.nix
+++ b/pkgs/by-name/ge/geekbench/package.nix
@@ -21,6 +21,10 @@ let
       url = "https://cdn.geekbench.com/Geekbench-${version}-LinuxARMPreview.tar.gz";
       hash = "sha256-blmsuD5t6jZx4uKVNl/DfED90oDNvd1QrPJIkQ4UoOM=";
     };
+    "riscv64-linux" = {
+      url = "https://cdn.geekbench.com/Geekbench-${version}-LinuxRISCVPreview.tar.gz";
+      hash = "sha256-TByNeLqqHrnrLcX/meXNy6Evvebf0/xWnUohd/TwiAk=";
+    };
   };
   geekbench_avx2 = lib.optionalString stdenv.hostPlatform.isx86_64 "geekbench_avx2";
 in
