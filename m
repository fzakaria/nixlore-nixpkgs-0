From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eclipses.eclipse-platform: 4.40 -> 4.41
Date: Thu, 24 Sep 2026 20:55:07 +0000
Message-ID: <566639.patch.a57f098a3449@nixpkgs.nixlore.dev>
In-Reply-To: <566639@nixpkgs.nixlore.dev>
References: <566639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566639/commits/a57f098a3449dd6ec195aebaa76195460c418714
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

includes updating from jdk 21 to jdk 25, as some flavors of eclipse
now require it
---
 pkgs/applications/editors/eclipse/default.nix |  4 +-
 .../editors/eclipse/eclipses.json             | 50 +++++++++----------
 2 files changed, 27 insertions(+), 27 deletions(-)

diff --git a/pkgs/applications/editors/eclipse/default.nix b/pkgs/applications/editors/eclipse/default.nix
index a707927a54b4..de9d3058164b 100644
--- a/pkgs/applications/editors/eclipse/default.nix
+++ b/pkgs/applications/editors/eclipse/default.nix
@@ -12,7 +12,7 @@
   glib,
   gtk3,
   libxtst,
-  jdk,
+  jdk25,
   gsettings-desktop-schemas,
   webkitgtk_4_1 ? null, # for internal web browser
   buildEnv,
@@ -59,7 +59,6 @@ let
       libx11
       libxrender
       zlib
-      jdk
       glib
       gtk
       libxtst
@@ -67,6 +66,7 @@ let
       webkitgtk_4_1
       makeWrapper
       ;
+    jdk = jdk25;
   };
   buildEclipse =
     eclipseData:
diff --git a/pkgs/applications/editors/eclipse/eclipses.json b/pkgs/applications/editors/eclipse/eclipses.json
index ba1f2aa9d53f..a7639659bffb 100644
--- a/pkgs/applications/editors/eclipse/eclipses.json
+++ b/pkgs/applications/editors/eclipse/eclipses.json
@@ -1,90 +1,90 @@
 {
   "platform_major": "4",
-  "platform_minor": "40",
-  "version": "4.40",
+  "platform_minor": "41",
+  "version": "4.41",
   "year": "2026",
-  "month": "06",
-  "buildmonth": "06",
-  "dayHourMinute": "010713",
+  "month": "09",
+  "buildmonth": "08",
+  "dayHourMinute": "281142",
   "eclipses": {
     "cpp": {
       "description": "Eclipse IDE for C/C++ Developers",
       "dropUrl": false,
       "hashes": {
-        "x86_64": "sha256-b+H8RW9VBysVEVqEHV907FmUXvl5guCFeCW9tmk3UMM=",
-        "aarch64": "sha256-51UBeTa7w56nZcoBI6Sj4Qg8K26wMmRCSoR9NjGcpb4="
+        "x86_64": "sha256-Uld5R0gZiyQl9z5slDKet1rwOVI1+3s0izohXrHzu8A=",
+        "aarch64": "sha256-h/I10IeYUQRHPuuwQrbSrNaRq5Py3m5xAF0lCFQv++s="
       }
     },
     "dsl": {
       "description": "Eclipse IDE for Java and DSL Developers",
       "dropUrl": false,
       "hashes": {
-        "x86_64": "sha256-PfI3nBXddsVEG5BPnni9ZDibS4oyuHK5LMt8gVhmsLo=",
-        "aarch64": "sha256-cG68toeueODJgWClEDHe1Uwj49icbi5XvUfC/cdaDwc="
+        "x86_64": "sha256-c7VkCQ35jI1+hzLrvQzxJKNVFlrVshSvRR3GLfBonqY=",
+        "aarch64": "sha256-698hj+jklZZiEVPZoFm7LB7H8EBfrxagvEEWQAg9uw8="
       }
     },
     "embedcpp": {
       "description": "Eclipse IDE for Embedded C/C++ Developers",
       "dropUrl": false,
       "hashes": {
-        "x86_64": "sha256-Fen7qR/w2TkKxom/iBReSwJ5tXpUv30tQZ4hZikeTUc=",
-        "aarch64": "sha256-4bFpMX01VtT38S/Vxm7cA8Ye5o0Swc6oKFg5DGCW4Lw="
+        "x86_64": "sha256-4S0emPMs12Ua7vRj/vZjC/VWDRyqk2gDw3kvr+g8GGc=",
+        "aarch64": "sha256-hDhcTqhUuHDePcQchOJ3uGxOCFYBIan5vuFLjZU4FtY="
       }
     },
     "modeling": {
       "description": "Eclipse Modeling Tools",
       "dropUrl": false,
       "hashes": {
-        "x86_64": "sha256-jWeFmMGKEJvUAWzUx+b/ErcFBNiwTktpcc86oaxgL3A=",
-        "aarch64": "sha256-5IiL8Bjx0Jz+3bmnkS8/RNZKNgrUkFmAYrne39jJhd0="
+        "x86_64": "sha256-Fq9po58S0MMxs9evTZQL8cPPqHnesxJ7b0DIc/bC7Aw=",
+        "aarch64": "sha256-bqzq9kXhSp0hGsxsbe7+jfoo6K057pREx2vRo/INhT4="
       }
     },
     "platform": {
       "description": "Eclipse Platform ${year}-${month}",
       "dropUrl": true,
       "hashes": {
-        "x86_64": "sha256-GOKcF3LFRwNv2W76ZjOiy9F3RUt4xqnPJ1+6Fr7J35U=",
-        "aarch64": "sha256-qraHWcsBZR5iAWkXobH4CueVKCgnI8KokH7siy2RVg0="
+        "x86_64": "sha256-p1Ik19qKj9llJ4l/156jMq1J72gqxKSjqWdCuQc3/L8=",
+        "aarch64": "sha256-MbFhg7cS4dkwxxa+GWXM0itctDAlZ/I0wnMsQU7kMcQ="
       }
     },
     "SDK": {
       "description": "Eclipse ${year}-${month} Classic",
       "dropUrl": true,
       "hashes": {
-        "x86_64": "sha256-RQwJWf7myQEBsQr1/l3zXiOqcYYDvSFn9U+Ti7ngawg=",
-        "aarch64": "sha256-233IvE4BjvwoAP18qqmwXO6a90O9pzbs+OtBHALADx0="
+        "x86_64": "sha256-W7bKI+f5VIb8r0wfAdZqJC2aOn1kzT1XL9ZeA3abLHw=",
+        "aarch64": "sha256-2D5r5aSZ3irVWkEX9JFw9WORzx3rULOAeJXvSMjElaY="
       }
     },
     "java": {
       "description": "Eclipse IDE for Java Developers",
       "dropUrl": false,
       "hashes": {
-        "x86_64": "sha256-Xg9sJB/QRTBhjfUm2EcVAWPCpjnyvWqlcMpgj/h48e4=",
-        "aarch64": "sha256-Df0EMVLfpB29Rw8uos0PT8B23iMaxIHKDwUa0bUV3Qo="
+        "x86_64": "sha256-GoNtztzDU1Z/Fklk7LJRvwR3z/sm3sHMSbz27BLYLso=",
+        "aarch64": "sha256-N/i/+Rzirzi7aRqwYI4RhK9Iy0itBNorsJqVaLqQX40="
       }
     },
     "jee": {
       "description": "Eclipse IDE for Enterprise Java and Web Developers",
       "dropUrl": false,
       "hashes": {
-        "x86_64": "sha256-Id72dbNgKN1YrZAsxnjUTlQY8ao3GuVoNqcYt14D/F0=",
-        "aarch64": "sha256-PMFyR/IS6KOhiHTsZ8e9GytwndqHta45sfMuxxWcM8Q="
+        "x86_64": "sha256-2xKe8fk4HpT1QkSSE16GQGpiChrGwEx0Q0zW1if3KHo=",
+        "aarch64": "sha256-zvLiqfB1nctV+9elVJ6+Y6WHI+jxo4GUlpYbsDHQqaE="
       }
     },
     "committers": {
       "description": "Eclipse IDE for Eclipse Committers and Eclipse Platform Plugin Developers",
       "dropUrl": false,
       "hashes": {
-        "x86_64": "sha256-D7Y0XW2BAUj0FjWo3RSEy0rLC+8coZ0KmQKSOj4FYYw=",
-        "aarch64": "sha256-ci/ZJqxyF5krHsNd0ZfgOi5Y/0WID6GvX5yyXmXvvGs="
+        "x86_64": "sha256-RhYMb5oA+BnnFXwoyhmaIDHQyHWQFfCwdylpqINz1sI=",
+        "aarch64": "sha256-RokgSN8jE12A+6T3A8U2I/lLqI/35Crdq+nXEzvHSGw="
       }
     },
     "rcp": {
       "description": "Eclipse IDE for RCP and RAP Developers",
       "dropUrl": false,
       "hashes": {
-        "x86_64": "sha256-eo2I1lfFmN8auCxJp+YlAK+dLaYfqhuFyWOKrXQLMQ0=",
-        "aarch64": "sha256-TXz4DEk0QITXkNOIkd3055QhfS7zOfI6FEIupIE97BE="
+        "x86_64": "sha256-F6mcqyLuN7pf5BbZgnIlY9nJWoybhJn5qe9tvWx7xAo=",
+        "aarch64": "sha256-51qyMXx6ZTiVKUMUbgjL+15KdI+4X3Ud6XbgaOPT75M="
       }
     }
   }
