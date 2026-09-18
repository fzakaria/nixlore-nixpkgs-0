From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sidequest: mark as vulnerable
Date: Fri, 18 Sep 2026 19:46:11 +0000
Message-ID: <564698.patch.b30eccf3097c@nixpkgs.nixlore.dev>
In-Reply-To: <564698@nixpkgs.nixlore.dev>
References: <564698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564698/commits/b30eccf3097cbefde303fc496ef70684d7887658
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sidequest/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/si/sidequest/package.nix b/pkgs/by-name/si/sidequest/package.nix
index 810be2a266e1..74d69551017b 100644
--- a/pkgs/by-name/si/sidequest/package.nix
+++ b/pkgs/by-name/si/sidequest/package.nix
@@ -151,5 +151,8 @@ buildFHSEnv {
     ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "sidequest";
+    knownVulnerabilities = [
+      "Uses EOL Electron 29, many known CVEs."
+    ];
   };
 }
