From: "indium114" <indium114@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mindustry: 160.7 -> 160.8
Date: Thu, 19 Nov 2026 13:00:45 +0000
Message-ID: <590456.patch.df111e867060@nixpkgs.nixlore.dev>
In-Reply-To: <590456@nixpkgs.nixlore.dev>
References: <590456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590456/commits/df111e8670600c59ef9a066799b34218d444df76
X-GitHub-Login: indium114
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mindustry/deps.json   | 8 ++++----
 pkgs/by-name/mi/mindustry/package.nix | 6 +++---
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mi/mindustry/deps.json b/pkgs/by-name/mi/mindustry/deps.json
index 365a14742115..bd84d7a8684b 100644
--- a/pkgs/by-name/mi/mindustry/deps.json
+++ b/pkgs/by-name/mi/mindustry/deps.json
@@ -39,10 +39,10 @@
   }
  },
  "https://repo.maven.apache.org/maven2": {
-  "at/yawk/lz4#lz4-java/1.10.2": {
-   "jar": "sha256-JS2r1YbSIUmjFmGor8GlB0dxTrGimL1KbngMjJGhOGY=",
-   "module": "sha256-LYLf2sMRuwSqec4UpQGJCvdAbJyj6CQHMidx1/QaXrQ=",
-   "pom": "sha256-7o1bwxjqVI5VT8I/gm1Fooq5AEpGqZ4dkaZIQxuHcAc="
+  "at/yawk/lz4#lz4-java/1.12.0": {
+   "jar": "sha256-McKHBB6rQfJFnpNlnUkWLv8BWg64WId+HF6dzOGhDCY=",
+   "module": "sha256-mIlTVqL/WqxaB4ELYbIQ+5/NG1eT96bTsz+Gx+HHc1c=",
+   "pom": "sha256-UusxkvioR2bY22EBvd44jnD7/MQFJdWVgjy/FCaTC44="
   },
   "ch/qos/logback#logback-classic/1.4.12": {
    "jar": "sha256-S0qZ4ZMbsOpsC2xI1CvEjN42oY6Nycwve4yKI2TC7JM=",
diff --git a/pkgs/by-name/mi/mindustry/package.nix b/pkgs/by-name/mi/mindustry/package.nix
index 00c0e76d9069..fb2f3a067236 100644
--- a/pkgs/by-name/mi/mindustry/package.nix
+++ b/pkgs/by-name/mi/mindustry/package.nix
@@ -38,7 +38,7 @@
 
 let
   pname = "mindustry";
-  version = "160.7";
+  version = "160.8";
   buildVersion = makeBuildVersion version;
 
   jdk = jdk17;
@@ -48,14 +48,14 @@ let
     owner = "Anuken";
     repo = "Mindustry";
     tag = "v${version}";
-    hash = "sha256-b6zbdd8/MD5WzGTQ2LPMnZ09H/cVAsxksKwjTuPm8NE=";
+    hash = "sha256-ZpLUzYogaUehv1dOTfNAC7xqJ6zjxLTtyqHh+OM1FHY=";
   };
   Arc = fetchFromGitHub {
     name = "Arc-source";
     owner = "Anuken";
     repo = "Arc";
     tag = "v${version}";
-    hash = "sha256-sQ9QnMBqbcdVKoNLfdyUCvFsBd92f04aKystrhCfsfo=";
+    hash = "sha256-Pg/oO5Ur0RuDvYxtJy/zialDtXvxbbnSloemad/6q80=";
   };
   soloud = fetchFromGitHub {
     owner = "Anuken";
