From: "quasigod" <quasigod-io@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arjun: 2.2.7 -> 2.2.7-unstable-2025-02-20
Date: Mon, 10 Nov 2025 19:46:30 +0000
Message-ID: <460451.patch.3e6b7e640054@nixpkgs.nixlore.dev>
In-Reply-To: <460451@nixpkgs.nixlore.dev>
References: <460451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460451/commits/3e6b7e640054b96d7c41d5b17d93471adb441390
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arjun/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ar/arjun/package.nix b/pkgs/by-name/ar/arjun/package.nix
index b05a4f4159af..dfc864dffe38 100644
--- a/pkgs/by-name/ar/arjun/package.nix
+++ b/pkgs/by-name/ar/arjun/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "arjun";
-  version = "2.2.7";
+  version = "2.2.7-unstable-2025-02-20";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "s0md3v";
     repo = "Arjun";
-    tag = version;
-    hash = "sha256-XEfCQEvRCvmNQ8yOlaR0nd7knhK1fQIrXEfQgrdVDrs=";
+    rev = "d1fb995cb1e064d4e171d83f19f6af79b0a3c5ce";
+    hash = "sha256-z6YGCwypp69+98KSC1YUzJETfwb3V4Qp1sV5V3N9zMI=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
@@ -32,7 +32,7 @@ python3.pkgs.buildPythonApplication rec {
   meta = {
     description = "HTTP parameter discovery suite";
     homepage = "https://github.com/s0md3v/Arjun";
-    changelog = "https://github.com/s0md3v/Arjun/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/s0md3v/Arjun/blob/${src.rev}/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ octodi ];
     mainProgram = "arjun";
