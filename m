From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: update various
Date: Wed, 04 Nov 2026 18:20:44 +0000
Message-ID: <583271.patch.cc0d615a3452@nixpkgs.nixlore.dev>
In-Reply-To: <583271@nixpkgs.nixlore.dev>
References: <583271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583271/commits/cc0d615a3452311b09bc6191cb2c531bc089b2b1
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

discord-canary: 1.0.2421 -> 1.0.2440
discord-development: 1.0.1018 -> 1.0.1020
discord-ptb: 1.0.225 -> 1.0.225
discord: 1.0.168 -> 1.0.168
pkgsCross.aarch64-darwin.discord-canary: 0.0.1446 -> 0.0.1472
pkgsCross.aarch64-darwin.discord-development: 1.0.1030 -> 1.0.1034
pkgsCross.aarch64-darwin.discord-ptb: 0.0.269 -> 0.0.269
pkgsCross.aarch64-darwin.discord: 0.0.420 -> 0.0.421
---
 pkgs/by-name/di/discord/sources.json | 326 +++++++++++++--------------
 1 file changed, 163 insertions(+), 163 deletions(-)

diff --git a/pkgs/by-name/di/discord/sources.json b/pkgs/by-name/di/discord/sources.json
index d677a6b27ea8..814df9d9268b 100644
--- a/pkgs/by-name/di/discord/sources.json
+++ b/pkgs/by-name/di/discord/sources.json
@@ -1,163 +1,163 @@
 {
   "linux-canary": {
     "distro": {
-      "hash": "sha256-PP9/WDCDo29g8LNRs48CLO5BDrm3FD8IO5mhOxijT2w=",
-      "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2421/full.distro"
+      "hash": "sha256-M+OsXQ3cI7JtSt6h7Nxo1sjGYoPGlRF73Mu73usP3M0=",
+      "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2440/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_cloudsync": {
         "hash": "sha256-MDFhAo48LbCn6NKMjSEAfI9h1rINNZv/7nEyg2x5wQ0=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2421/discord_cloudsync/1/full.distro",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2440/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-htp+ZPiL6QDcVtU5nt8quM6vCv7X+jOL6253QRPDCw4=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2421/discord_desktop_core/1/full.distro",
+        "hash": "sha256-QbUUl7lysPLizrYUpdCVr7dHEuqvCcuj5aGJK4vz+hM=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2440/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-0+xN5bZWwtR6iHdTmxpGPmDU1kFuXUcJ8S3tBPEds2Y=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2421/discord_dispatch/1/full.distro",
+        "hash": "sha256-iqhWVqEWJdBGihkwHAX3YwzBA573pJtu7JqChIiuzOQ=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2440/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-x3QajLN0OMrfKRqbFESaXgl/nCcLF+wmwUNXQhdH8Ng=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2421/discord_erlpack/1/full.distro",
+        "hash": "sha256-o9wJrx+yWFB1W0lD2GcfTHZPGDPv+656VQlYSOFy+98=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2440/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-CaXQaxY3sV1iPvSvhZ6FVDboOqvnIXdXaBXRttYHkNk=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2421/discord_game_utils/1/full.distro",
+        "hash": "sha256-uvCCUHYgY6uomonXZEC2/qYAUedso6RrIsfD8PZ3vvw=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2440/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-zGJysXxi29KgCsjXKgLFU9UoNIZ8IjHNPHQNVgj9lNA=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2421/discord_krisp/1/full.distro",
+        "hash": "sha256-4FLjUYnNc8i7ajSqilPrMGjysTceFtiHD6kSEraZesE=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2440/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-EsBKL0sIVAxbTv0Fcr5cUNKgFyDWQBPqP4uZGXOEm98=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2421/discord_modules/1/full.distro",
+        "hash": "sha256-5q7tzGPBjzworwJKPamcXw7oJw00mXpXrJbSvfOJwWA=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2440/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_ndi": {
-        "hash": "sha256-/5CYs1db8em2EffBJK/Y1aUToxO3jIvfDi7psFY9X4o=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2421/discord_ndi/1/full.distro",
+        "hash": "sha256-8CinsIwydQ8uXFRbmFy7/klOWJTG0FBiGFW2nq0xAyo=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2440/discord_ndi/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-wKGronHUrpZMC98Gk0ozupWKVzL8bL50THccmxXMIvg=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2421/discord_rpc/1/full.distro",
+        "hash": "sha256-DO5w3kFoeJrjUT7tvdpHmxFlaQG1qhbC6nPA4s1psgo=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2440/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-wXTg2ZvcyyUZoiWwNV9N2MY4n/S2WbcqNvHLteKK+/Q=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2421/discord_spellcheck/1/full.distro",
+        "hash": "sha256-jPSERVJrxbVG32TSr6GWHXhfbebcHWricHhy1qPHGrE=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2440/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_sysimg": {
         "hash": "sha256-48yndoquz64EA2Aq2xn8CRnBeU8h0doxtyXAid26go4=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2421/discord_sysimg/1/full.distro",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2440/discord_sysimg/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-hVftD4rXvGMUEg0+fK8YQ9kq4lVeWasDAHxcP2J4Zt0=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2421/discord_utils/1/full.distro",
+        "hash": "sha256-+w5UJlvicmWTK2Dy/+b7Qcb6UnBmO6sRsIi8lWmmZfo=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2440/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-Zl2xwFCY5AoDRd9y5uL6YTB/pGeYjLh1PkEH779HXD0=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2421/discord_voice/1/full.distro",
+        "hash": "sha256-Cx8AH7LjyoQpI1jIFg7sPkcOPxMHzb9ST1fwi21gObs=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2440/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
         "hash": "sha256-qvSpH2dK9/Kwe6/VZCtbEzk/zzA2/iqhsLlb5eeGgXM=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2421/discord_zstd/1/full.distro",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2440/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "1.0.2421"
+    "version": "1.0.2440"
   },
   "linux-development": {
     "distro": {
-      "hash": "sha256-kxl7hS8kF6QIm3lv41ZRXqAzuUwLe2/ndTYwTstnVs0=",
-      "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1018/full.distro"
+      "hash": "sha256-OFZaPQwuHNKZ56+6yM9tNv5ebCAZrFonFM63/w/yPbA=",
+      "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1020/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_cloudsync": {
         "hash": "sha256-7Buvq6sFe/E00nU9lo2wN4ptvfCkOyfHkMKwRXtkSBo=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1018/discord_cloudsync/1/full.distro",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1020/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-9eE3BWBmhkuEq3gJXhIPTwujmnYX/1+Y6JGOepZyfEQ=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1018/discord_desktop_core/1/full.distro",
+        "hash": "sha256-lQGISJs9SZ0wotZUpI1tjMXHq5tPl+qIc4oO24LGgF4=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1020/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
         "hash": "sha256-8tJEKYma4VjKGy80PAHQJg3mrNFx1KiRTLFxnc6W304=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1018/discord_dispatch/1/full.distro",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1020/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-WMLtzkqoNb/s2mHcFIJI2HWFjuj7pIY4wMexPPYzcJc=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1018/discord_erlpack/1/full.distro",
+        "hash": "sha256-xRs/UGPTAt5S+zvm1lcTf+EGefvB57sE0HfgY29W6YA=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1020/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-o64P1loPiTClakQsoOOpbx2nkZ5+rr2dCfgXqWlbfLk=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1018/discord_game_utils/1/full.distro",
+        "hash": "sha256-thFI/TdFBDVdGF1hhCXCGOTTg1k/dsaA/yMm318CXUQ=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1020/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-zPwASSnGJPTNkASw9XvFcP2zp89nBz2y47NEaN2HdjU=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1018/discord_krisp/1/full.distro",
+        "hash": "sha256-IiMbBFsOS6S2vdzRbcFYwFRnBVvb8ozUpPa8Kk8KU7o=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1020/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-QFHHBDcpbgLw+4D/SXJn1ONZqrll9h+NY7FTeqBBg9o=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1018/discord_modules/1/full.distro",
+        "hash": "sha256-PsFoT/zZ0/PMNnvKfpFCog2hpFAZARUM/3NckGHX1Ak=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1020/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_ndi": {
-        "hash": "sha256-dhoI9qTeG/OTyG0hMM7qac6IXHh38oMU9zoegPvMOCw=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1018/discord_ndi/1/full.distro",
+        "hash": "sha256-JgH/OS1fPhVwoNH58Iqn1XbaJCV1pKcmcaSZi4Xdtz0=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1020/discord_ndi/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-Hb/oObVnqVaNn0KwLc9u8dbR/XEWMCCCeiE/df0vcmg=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1018/discord_rpc/1/full.distro",
+        "hash": "sha256-U0VOo0RPcK3hw4tiLofQroExNdvYhb0M8bwUnGhSF7s=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1020/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-sHem5msKKUApIkms6i4fpFs5ye961FsZWvoxcFHwtK4=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1018/discord_spellcheck/1/full.distro",
+        "hash": "sha256-/FAvRVAwgWgWxph3/HZkLPvZtg7lYRrMQP4ngIoPnMg=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1020/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_sysimg": {
         "hash": "sha256-euWikj1D8taOM4rTncDucZIpix3cGstgtpdbvlsQ7yQ=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1018/discord_sysimg/1/full.distro",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1020/discord_sysimg/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-x8T4Z9zUeLspcSobN9NuJ/3jG5cy+RGcuOrX7Rff37Y=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1018/discord_utils/1/full.distro",
+        "hash": "sha256-y5wma3WlfNn8lN+fu7KvXF/J4Hac70STAZRJWGjRq6Y=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1020/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-6U6Hr6CxNkG3ckOR1YH6uPxIEXgDWIBDD7mTSRFEKmE=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1018/discord_voice/1/full.distro",
+        "hash": "sha256-4JGu/OnRC0StVLtcDE3IwQJWsiZKJk41JYopBFO1tJE=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1020/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
         "hash": "sha256-KuWKA5s3PGXk3uMOkZ74uvbElbDUuKYQ80mnzk4tZCI=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1018/discord_zstd/1/full.distro",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1020/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "1.0.1018"
+    "version": "1.0.1020"
   },
   "linux-ptb": {
     "distro": {
@@ -321,193 +321,193 @@
   },
   "osx-canary": {
     "distro": {
-      "hash": "sha256-cKoFMBSQxwMV8jS33yXroE2aVTNsLzzMK6Wcy832sx4=",
-      "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/full.distro"
+      "hash": "sha256-bExyEQlcbUiaF/M5b+mRl5VLtsdfoBP3iEr4MF+TjMI=",
+      "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_cloudsync": {
-        "hash": "sha256-Pp/XTBnUGnNpLVO6bd4udexci0tPdL1pONtpxkKE9jg=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_cloudsync/1/full.distro",
+        "hash": "sha256-szQA8aD9vlnOt170FGWDjLSnLjtx0Wag5OP5VYLBAiw=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-htp+ZPiL6QDcVtU5nt8quM6vCv7X+jOL6253QRPDCw4=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_desktop_core/1/full.distro",
+        "hash": "sha256-QbUUl7lysPLizrYUpdCVr7dHEuqvCcuj5aGJK4vz+hM=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-b7Ufb3z3CxsE7wkAxpy1vw6AyM0qT/3a4C1K7UK8rAc=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_dispatch/1/full.distro",
+        "hash": "sha256-8ePMyZa1HBtod7LJfwcHco04JdxzuqNWGziqdyb7+MY=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-kwy0XcKALyamyVjxsL+WUFTGBGGsA5wTiVha3xEO5DM=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_erlpack/1/full.distro",
+        "hash": "sha256-hPWDqxTMUQWD/7nOdoS0ALT8Acn4B/gf2hzqXylcRlk=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-d8Gh7UyyuvDQsVDxHgfRJHbzQa5Y06Nm9BiHRr+DwT4=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_game_utils/1/full.distro",
+        "hash": "sha256-VekxcgxDzVYZHSAGjpNLBf02i9OuiJRlcjZDZaNjG1Y=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_intents": {
-        "hash": "sha256-SXXdxw+Jsp2nMNIvMSVi6ll1Fx1uJQydJecLOCSZwTc=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_intents/1/full.distro",
+        "hash": "sha256-/j1Zo/cqfUSwKoXTQJOLBHN3RkTHxdYLzSELQP13vRM=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_intents/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-MAjIRCbazr5cxtGDrunBig2/Rw9PGLeLbzNfJDNevk8=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_krisp/1/full.distro",
+        "hash": "sha256-fEcOUv9NHB3ukhMTaF8HoGB70ZCDgLdQxHUXwC/XDHU=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-OTF6KdNkm+IYNcK1V5HDaCRj18SaBfjF+/WxiGh73qg=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_modules/1/full.distro",
+        "hash": "sha256-R7GaCnnycUaz0m+qDhvj7f2sjGSx+wbCygcG+5MgefE=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_ndi": {
-        "hash": "sha256-B0lZas9YPNvvgQT6yp4+1exvp5wgXn/j+zCD5BlyhKg=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_ndi/1/full.distro",
+        "hash": "sha256-oPpq4nrg8CCQMayent1nxiDbpjAPGVzYhi1czutbct0=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_ndi/1/full.distro",
         "version": 1
       },
       "discord_notifications": {
-        "hash": "sha256-kYxFoT+byked8+V3AqqW7gcY5dIywIiUcTPv+Ws5qJc=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_notifications/1/full.distro",
+        "hash": "sha256-gK7q1zJpyynJ50b8fNz7d8FiBGeEI7FBZy+MwPtbCSk=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_notifications/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
         "hash": "sha256-5C3ORXGKOHt6xQqlD/Q94dpbALKYG025hJEtXmLroqQ=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_rpc/1/full.distro",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-d87Xbzi+7Em7Ft30KwOEvKvW9kGBQ+fPWiIfqziOzgQ=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_spellcheck/1/full.distro",
+        "hash": "sha256-p+qs9OjUMApWZ7KMlYA+0q/gPe81/TYAdTbzBOecWHw=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_sysimg": {
-        "hash": "sha256-qblpQSvluhm5X1gS9KVJz2WClnDSMG/ODylyluL2PC8=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_sysimg/1/full.distro",
+        "hash": "sha256-THn0rP8qzFLtRh3CEJxBR3cMa51Iqw2fdHNOxM1a+wk=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_sysimg/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-wcReLVqrQOdu0NFx8+QsCqEgLrFlSZUENio1npYbsXM=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_utils/1/full.distro",
+        "hash": "sha256-wD1YqmDOoBaHpKcHwYGvOLOn/W0JNaXzhlIC70cjslk=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-33c6WkxPjXYtU7wQmwFdgEH0SwmLXsjP6UQsd0RkzSg=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_voice/1/full.distro",
+        "hash": "sha256-PiOiWqph+5usdarFLFRkU8GUyr5OsfQO4ri+YS/MDxw=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_webauthn": {
-        "hash": "sha256-+loLcUlPHXrbBBPvmntQ0LQ/mwEh6pVZf9U3fFCeVL8=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_webauthn/1/full.distro",
+        "hash": "sha256-9kRLkdMR9BxQdAXtlL7nMao0egxzMr+6s0VNZLsZfM4=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_webauthn/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
-        "hash": "sha256-LWG/jGFkTggOkvt2FlJiG3U0DtmU6QV3cLgNlUZH+dM=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1446/discord_zstd/1/full.distro",
+        "hash": "sha256-qb3jPFkEt1x56xePO3D5hVqLlrwZfpITEqDL8FTHN4U=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "0.0.1446"
+    "version": "0.0.1472"
   },
   "osx-development": {
     "distro": {
-      "hash": "sha256-faxMZcjv2IxfpgfQiOymHsNt9KRoFRBcRLGBd+mbl4k=",
-      "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1030/full.distro"
+      "hash": "sha256-EynHRfdfZKBrGwQJwqslBHIoKcjKhgJM4CSqyXExm2g=",
+      "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_cloudsync": {
-        "hash": "sha256-Q1onBHz/xa/eHvYkdLaUtFGUusv1vwRhWFIXgeEW2mY=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1030/discord_cloudsync/1/full.distro",
+        "hash": "sha256-1X4g2MSiPEO15IcyhCgqiBlyc3NMid8c+CkHzgyEW/U=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-rethugXYeqHL6vIGOUh0d148+P/SiRql1j/O6CfC3L8=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1030/discord_desktop_core/1/full.distro",
+        "hash": "sha256-iP1K0p23PJCV19DsIAkp/5kPBOX+5kYLM/CMgj+gveg=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-nOXYGlsjlm+kkMLx8M7vF/18iUit+oA6UdqimIMthY4=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1030/discord_dispatch/1/full.distro",
+        "hash": "sha256-gkQFX+PbsNXRvbEs/6ENEryTKBzXxN4Vtetb5PNkXHo=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-iIYGs4eTIQRo2T+n1trSC1iFbfBfMRENNin8wOtmWq0=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1030/discord_erlpack/1/full.distro",
+        "hash": "sha256-PILumQP8mCj325nVps0eg5gBBDuTG+COI8fVo+wsMxI=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-hYmbJXUWV8jj1W+HFE3WabrJ0XQ3ZUqSGCANTkm+SZE=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1030/discord_game_utils/1/full.distro",
+        "hash": "sha256-/vXC2V1wUPEr8tvb0g8Ts2OHyT+kEC8jw5zDcboqUrk=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_intents": {
-        "hash": "sha256-tYvnYd8iihQW3bonS60RuNAq71u55LVcZrcxgIGgoRY=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1030/discord_intents/1/full.distro",
+        "hash": "sha256-K9EILg2BSHJpio1YlJkZ/Rm0Lsu56vN5os0tgAXUTiM=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_intents/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-5HvgxfO4yS19/lEpfttdX4O7mCwi5+3VvJnzOWzGLwU=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1030/discord_krisp/1/full.distro",
+        "hash": "sha256-nV5jqHZZ+ulDos3dzQ7bTEyr8dLgGEwidaVYISzAizk=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-bPvec7fIER1g/hfZYUTjP+ZNVUPd7IOhMnih0VVYH90=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1030/discord_modules/1/full.distro",
+        "hash": "sha256-s67g6aBtRbEloHb43s7wQ/7Y4RnevVt8daOZsIGsVrQ=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_ndi": {
-        "hash": "sha256-CEFxRJt0hLR3SVptgLbRWvtShIU1frtJpXd90Db7KHk=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1030/discord_ndi/1/full.distro",
+        "hash": "sha256-DUprtAcicDYCNmCfQslvs7ebH9LrcymfgNZuJ7+jiPQ=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_ndi/1/full.distro",
         "version": 1
       },
       "discord_notifications": {
-        "hash": "sha256-oceH2zwpt9o+xiUonQPM3peKrast486dkAqRlTTOAPg=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1030/discord_notifications/1/full.distro",
+        "hash": "sha256-XkVwbuD2t3mD/RIjuwKgYdu6/Yz+jF6W3zNYQhQuSX0=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_notifications/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
         "hash": "sha256-biZfY0D/9SKbsXhLtp+NEb+bIA5O8nDiJxM17HBiS2s=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1030/discord_rpc/1/full.distro",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-SzCpArdpNkFywvKWfsBOae3G6q+f0Mqae96EuIa4Fb8=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1030/discord_spellcheck/1/full.distro",
+        "hash": "sha256-C8pKnOppiE3HeBbXu4bS8/llQxcyKMjmBDJK2mn7rcE=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_sysimg": {
-        "hash": "sha256-aQYeGTIw8l4rssnDaclRPVOjS6YweGhMUphjQ7OboqU=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1030/discord_sysimg/1/full.distro",
+        "hash": "sha256-5A0btjuAfckA7HgAyQJzRqpAQHVyzSJwoBDKtkPLjMU=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_sysimg/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-U0fwGvCUnOSolbNU3aYZaJO7N/echFf9S0NH7L3ZG50=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1030/discord_utils/1/full.distro",
+        "hash": "sha256-sawX9i0B7tzX6r0GA4PJ+tsgzBhMsAYZ3HCWw3gPu7k=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-QdG6PNNzptRZ8gJW3gO+i8euHVRtEXRSoS851DvzWnw=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1030/discord_voice/1/full.distro",
+        "hash": "sha256-fe8zil8+yFj9s02mtgZEh5QEqn1bCwv+RWdRYfbwJ8A=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_webauthn": {
-        "hash": "sha256-WOItXMLQPUTHFoaEUOyHPVBN9Wb6DIz0QjIM+DiZyug=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1030/discord_webauthn/1/full.distro",
+        "hash": "sha256-sOXlbg3tjUfdjCvNkL53gDLeWCQHZTBylWTjGivijbU=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_webauthn/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
-        "hash": "sha256-8nRS3CzprFVhvZ2FwU67Da0TwkqjQavMb6FX8rTc9Og=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1030/discord_zstd/1/full.distro",
+        "hash": "sha256-GoqSv3eG3j8Aw2ElCufxWwbpTOnxs54+U7zwzBWbWEw=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "1.0.1030"
+    "version": "1.0.1034"
   },
   "osx-ptb": {
     "distro": {
@@ -606,97 +606,97 @@
   },
   "osx-stable": {
     "distro": {
-      "hash": "sha256-P3B3a/ncCNk2cbcVRJEdHnQRkzSSCLX//GNOlG0s01M=",
-      "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.420/full.distro"
+      "hash": "sha256-hGOglQUtcqpj+kRliPbVuIFbYr33rZTWSgpMpWew/T8=",
+      "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_cloudsync": {
-        "hash": "sha256-CKqcWCwmP57rzTjh2kUAJ0tThOoJ51AXM0K9lXVmAbE=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.420/discord_cloudsync/1/full.distro",
+        "hash": "sha256-ZEHSH/+8dVJu7hCmJ8ctpnCSiEqSQzuNZwpoNA9oLrc=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-CSmB45pNwZFZ29FQ2EySaZqfrE6PQqyKP0gPUewVkP8=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.420/discord_desktop_core/1/full.distro",
+        "hash": "sha256-VJ3P48d8wBdDxbKAcEjKQ7sHFIAF/QBnj1JKdET5y+Y=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-FTy/gTM3L5oO7s+JFKurzAuiiHWDo/URq+rM9m7Ol1k=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.420/discord_dispatch/1/full.distro",
+        "hash": "sha256-jpajc8hM5qtt6C1rclL0U95W9zrW3qz8iBc70WumDNQ=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-/Eog/LZqszeoTAwy4h/US0CB50NXnP7vnV73nTMaEU4=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.420/discord_erlpack/1/full.distro",
+        "hash": "sha256-0/Je3B8ZiM0wAFnbYiDGAj0y6YBFlyUYTQAEbHe5WpQ=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-YaNT1uWvIFEg9CXmaSBAi84+NaQS0hUgadBrR+BjIa0=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.420/discord_game_utils/1/full.distro",
+        "hash": "sha256-XhVFI6eYM2k3h6c8A4ewYtHNe9aK2+OqHnkKHtmiF9E=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_intents": {
-        "hash": "sha256-P5A/rGmdRVgUZh/QwLCeCXEdJy4fzKt3RIAc3CTdggE=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.420/discord_intents/1/full.distro",
+        "hash": "sha256-BAmW6olOs4KNkza83LuRQD86+4+PVndMXdNNeuyjVX8=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_intents/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-GjofzbvAJp5toJSdpxFzRHe48pSV1BpuuKKkhRpC5ao=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.420/discord_krisp/1/full.distro",
+        "hash": "sha256-9qxjbA+dmEF5uc339dTHICMEWPVvNSKHIYpHEqpFVdQ=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-X+R2wcZ3ySRk1ghg71LtvWeyI15jFoC/hti/89gTHqA=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.420/discord_modules/1/full.distro",
+        "hash": "sha256-B4Y8o+FX7TG+HTwYZlfcxtQZvy5Wgayp8Afc/qddDjA=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_ndi": {
-        "hash": "sha256-v3mDVo5Mt1DDRBsKmkePlgxpZyRBnDmVhQ7Yn7yOpIA=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.420/discord_ndi/1/full.distro",
+        "hash": "sha256-8WZQcUEtq90ZHeaWM+E3gR4O8hb4OunlJLoVO2wSdOk=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_ndi/1/full.distro",
         "version": 1
       },
       "discord_notifications": {
-        "hash": "sha256-wUKUJAmU7POSpxCWlGOB44NOAd84oacF1KbQcL1JSbg=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.420/discord_notifications/1/full.distro",
+        "hash": "sha256-QnzFZ6hsNAC/cxGb9j+kvEQyXzGLw847tnS5mBk64bg=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_notifications/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
         "hash": "sha256-j322UYKhsgAYkCLb4pRrIxRhP6jjYljvcz+CMNaHTUk=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.420/discord_rpc/1/full.distro",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-xbGXOPQ0gsHAaJdjTjezgWCqP4/6iPHjvdMU2BmjOcE=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.420/discord_spellcheck/1/full.distro",
+        "hash": "sha256-v4r4AYXJk+fiwLTZQNEpoAZjCmQtxGSzBqEoeg4yGBQ=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_sysimg": {
-        "hash": "sha256-/LGUddH7nzfvwVyZZzDcITFAQQypKhFJfrZBIUp9C9U=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.420/discord_sysimg/1/full.distro",
+        "hash": "sha256-nGJ5+rQuO0EgSViy1kBC41KSn260qLF3shY2oXntyP8=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_sysimg/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-1Tn2QJI9RBGP/vRZduAP2QCQyWwWckZA6FLUsqeC8DU=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.420/discord_utils/1/full.distro",
+        "hash": "sha256-JzkbLjnecdgeHng2qzWNYNJnjZCKfrQVvbXROu4Zrq8=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-ciq+3yDLWiGr43e+VdpEzZGIiAnKBTXajbI5tFvcOdI=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.420/discord_voice/1/full.distro",
+        "hash": "sha256-H9BWm+5hKCH4bvCyOJyMpak8Uje3lpDc3JqnLNXNUkA=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_webauthn": {
-        "hash": "sha256-wI8dMqw/yLbL8ZfsxTtL1Scgzr4rb1vL75JcH3zGbHk=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.420/discord_webauthn/1/full.distro",
+        "hash": "sha256-idG3VygxSMx0aZTX8AiYnuXCeybbzk+5Aqs7rmoF3M0=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_webauthn/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
-        "hash": "sha256-MhKC2jkBQeJFaOHcsImGGFcvS35g2h6xtSobXk8QhA0=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.420/discord_zstd/1/full.distro",
+        "hash": "sha256-hJssctJCL3OXAPNwp9cozIG7kUkG7HQ/qGjv5BW6T0Y=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "0.0.420"
+    "version": "0.0.421"
   }
 }
