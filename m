From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: update various
Date: Mon, 09 Nov 2026 17:57:58 +0000
Message-ID: <585608.patch.52d72f96f004@nixpkgs.nixlore.dev>
In-Reply-To: <585608@nixpkgs.nixlore.dev>
References: <585608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585608/commits/52d72f96f004de76eee7958ebb8db771ca3e25ed
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

discord-canary: 1.0.2440 -> 1.0.2475
discord-development: 1.0.1020 -> 1.0.1025
discord-ptb: 1.0.225 -> 1.0.226
discord: 1.0.168 -> 1.0.168
pkgsCross.aarch64-darwin.discord-canary: 0.0.1472 -> 0.0.1529
pkgsCross.aarch64-darwin.discord-development: 1.0.1034 -> 1.0.1035
pkgsCross.aarch64-darwin.discord-ptb: 0.0.269 -> 0.0.270
pkgsCross.aarch64-darwin.discord: 0.0.421 -> 0.0.421
---
 pkgs/by-name/di/discord/sources.json | 402 +++++++++++++--------------
 1 file changed, 201 insertions(+), 201 deletions(-)

diff --git a/pkgs/by-name/di/discord/sources.json b/pkgs/by-name/di/discord/sources.json
index 814df9d9268b..6e3867685968 100644
--- a/pkgs/by-name/di/discord/sources.json
+++ b/pkgs/by-name/di/discord/sources.json
@@ -1,243 +1,243 @@
 {
   "linux-canary": {
     "distro": {
-      "hash": "sha256-M+OsXQ3cI7JtSt6h7Nxo1sjGYoPGlRF73Mu73usP3M0=",
-      "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2440/full.distro"
+      "hash": "sha256-ZzdbGz+DtykN6F8CpquHbCX5D1V/ygc5GMETysAuel0=",
+      "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2475/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_cloudsync": {
-        "hash": "sha256-MDFhAo48LbCn6NKMjSEAfI9h1rINNZv/7nEyg2x5wQ0=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2440/discord_cloudsync/1/full.distro",
+        "hash": "sha256-XI0Alir3hj9ns6UkCcavaRMSS6Sc6RuWBoJhNJZUHYw=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2475/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-QbUUl7lysPLizrYUpdCVr7dHEuqvCcuj5aGJK4vz+hM=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2440/discord_desktop_core/1/full.distro",
+        "hash": "sha256-cCjhI4aL96YM3MPkotuEYPfkHGeh7V7H3h2wc07Zu+0=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2475/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-iqhWVqEWJdBGihkwHAX3YwzBA573pJtu7JqChIiuzOQ=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2440/discord_dispatch/1/full.distro",
+        "hash": "sha256-PFWNIVMwLyBxZQGMHGj34kj/r5z+HN673rD44uBI9b0=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2475/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-o9wJrx+yWFB1W0lD2GcfTHZPGDPv+656VQlYSOFy+98=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2440/discord_erlpack/1/full.distro",
+        "hash": "sha256-gmnS1gB2VYlT7C6huP9NX4Fp1f6n1MRDRqydyoBRqN4=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2475/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-uvCCUHYgY6uomonXZEC2/qYAUedso6RrIsfD8PZ3vvw=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2440/discord_game_utils/1/full.distro",
+        "hash": "sha256-cQcDbs+mgRa6R61O3Rle3PPIJj6nK7hMlwYz6jq/AMs=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2475/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-4FLjUYnNc8i7ajSqilPrMGjysTceFtiHD6kSEraZesE=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2440/discord_krisp/1/full.distro",
+        "hash": "sha256-yE1BDHEgpAqD6uWsZKhYS2Z4Qd41MxLDfWDqMazAx4k=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2475/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-5q7tzGPBjzworwJKPamcXw7oJw00mXpXrJbSvfOJwWA=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2440/discord_modules/1/full.distro",
+        "hash": "sha256-3J/2FXo8Xq/r/BlO1VfrJaGvOuhYniBwyQeNKgHeULY=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2475/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_ndi": {
-        "hash": "sha256-8CinsIwydQ8uXFRbmFy7/klOWJTG0FBiGFW2nq0xAyo=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2440/discord_ndi/1/full.distro",
+        "hash": "sha256-r9AuD50aUUU4+2bJfDvj/j+WqLUWjP6WdIIFFkBgJx0=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2475/discord_ndi/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-DO5w3kFoeJrjUT7tvdpHmxFlaQG1qhbC6nPA4s1psgo=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2440/discord_rpc/1/full.distro",
+        "hash": "sha256-EBRBLDKkobcFba/l110ol7eA1VWx4r0A779Mv1ksto0=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2475/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-jPSERVJrxbVG32TSr6GWHXhfbebcHWricHhy1qPHGrE=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2440/discord_spellcheck/1/full.distro",
+        "hash": "sha256-OKZB29DeZ7WgSMykrSWuEWKvly+llwizJXt2pHtuxzA=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2475/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_sysimg": {
-        "hash": "sha256-48yndoquz64EA2Aq2xn8CRnBeU8h0doxtyXAid26go4=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2440/discord_sysimg/1/full.distro",
+        "hash": "sha256-x/EUPzTqQrfymdRII9O0pV0y5Aft8kKHAgXHW3lli0s=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2475/discord_sysimg/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-+w5UJlvicmWTK2Dy/+b7Qcb6UnBmO6sRsIi8lWmmZfo=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2440/discord_utils/1/full.distro",
+        "hash": "sha256-1i3eyr96lHvQD9s49E53Jr9rHNk5Ket1YNGOCb9vT58=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2475/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-Cx8AH7LjyoQpI1jIFg7sPkcOPxMHzb9ST1fwi21gObs=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2440/discord_voice/1/full.distro",
+        "hash": "sha256-3m2EQanD0Sj/1tu00E/+VmHBKsnl0gqWvOuw6/7roVI=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2475/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
-        "hash": "sha256-qvSpH2dK9/Kwe6/VZCtbEzk/zzA2/iqhsLlb5eeGgXM=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2440/discord_zstd/1/full.distro",
+        "hash": "sha256-WdpqyTAvE6m/85xocvS/wjAAyaSXT9u+tlm7bWbwaws=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2475/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "1.0.2440"
+    "version": "1.0.2475"
   },
   "linux-development": {
     "distro": {
-      "hash": "sha256-OFZaPQwuHNKZ56+6yM9tNv5ebCAZrFonFM63/w/yPbA=",
-      "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1020/full.distro"
+      "hash": "sha256-fMJuRnqn8KMOG2RN1SATFe5j8Mg+HzjXn4kaZwA2c1E=",
+      "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1025/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_cloudsync": {
-        "hash": "sha256-7Buvq6sFe/E00nU9lo2wN4ptvfCkOyfHkMKwRXtkSBo=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1020/discord_cloudsync/1/full.distro",
+        "hash": "sha256-YACmBxN0/boHzVthwZvnoQbK4WtZf+x3GXf2OWV2DME=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1025/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-lQGISJs9SZ0wotZUpI1tjMXHq5tPl+qIc4oO24LGgF4=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1020/discord_desktop_core/1/full.distro",
+        "hash": "sha256-9oFqI3L/aWSZP7+TqJEyf/yZccKHvgb4Jv9EyL22fCY=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1025/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-8tJEKYma4VjKGy80PAHQJg3mrNFx1KiRTLFxnc6W304=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1020/discord_dispatch/1/full.distro",
+        "hash": "sha256-uOGmPp92o5M4LIk5Cw71miBe2jv5HJWutI6O8Th8IcU=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1025/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-xRs/UGPTAt5S+zvm1lcTf+EGefvB57sE0HfgY29W6YA=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1020/discord_erlpack/1/full.distro",
+        "hash": "sha256-aCZxkvs6LViE7o9BUuA2UOCeEV5XptBg4fnaTM8YwzA=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1025/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-thFI/TdFBDVdGF1hhCXCGOTTg1k/dsaA/yMm318CXUQ=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1020/discord_game_utils/1/full.distro",
+        "hash": "sha256-ZUq/zXYzKBX8GGzIkw9smGGMGBacb0rKIxKD95aZmb0=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1025/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-IiMbBFsOS6S2vdzRbcFYwFRnBVvb8ozUpPa8Kk8KU7o=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1020/discord_krisp/1/full.distro",
+        "hash": "sha256-9Ka8510RnQIevZ9ACAkIMkSm5c2/0dOQc0EKndB9x7w=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1025/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-PsFoT/zZ0/PMNnvKfpFCog2hpFAZARUM/3NckGHX1Ak=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1020/discord_modules/1/full.distro",
+        "hash": "sha256-BcWIpB+qWfrQ9gAPJbgHAhHJX9YaKSSMEdhgfQl7vFg=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1025/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_ndi": {
-        "hash": "sha256-JgH/OS1fPhVwoNH58Iqn1XbaJCV1pKcmcaSZi4Xdtz0=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1020/discord_ndi/1/full.distro",
+        "hash": "sha256-zSEMUbTTWrimNTKdQlhb1Yl+uJcDgfvKqzBBDOae8x8=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1025/discord_ndi/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-U0VOo0RPcK3hw4tiLofQroExNdvYhb0M8bwUnGhSF7s=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1020/discord_rpc/1/full.distro",
+        "hash": "sha256-D0jhICBQZ6Lh2sjUoqRfrEUUv+H/pZkGuddVT/HttYs=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1025/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-/FAvRVAwgWgWxph3/HZkLPvZtg7lYRrMQP4ngIoPnMg=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1020/discord_spellcheck/1/full.distro",
+        "hash": "sha256-lkwpPyFZWNDk/CgWPI/vSswkLOJFduj8FHpeqR8mF38=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1025/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_sysimg": {
-        "hash": "sha256-euWikj1D8taOM4rTncDucZIpix3cGstgtpdbvlsQ7yQ=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1020/discord_sysimg/1/full.distro",
+        "hash": "sha256-ZZpGsPfcYStrvmfD7Ug6U3OOLOB6Gd5N7c2ftWGldqE=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1025/discord_sysimg/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-y5wma3WlfNn8lN+fu7KvXF/J4Hac70STAZRJWGjRq6Y=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1020/discord_utils/1/full.distro",
+        "hash": "sha256-liMN2e/odon/wL9Z8ZIRVdndm0wfPsQWX5Pt5a+YrkI=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1025/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-4JGu/OnRC0StVLtcDE3IwQJWsiZKJk41JYopBFO1tJE=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1020/discord_voice/1/full.distro",
+        "hash": "sha256-bDULfxLvFs0SGgWXHaPcaTjRRjUvpN3xBcaA9ipSqtk=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1025/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
-        "hash": "sha256-KuWKA5s3PGXk3uMOkZ74uvbElbDUuKYQ80mnzk4tZCI=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1020/discord_zstd/1/full.distro",
+        "hash": "sha256-MBbv45wf7NlxpQVsTz4KJwNBpB++kbUrMvaQWpNfjFc=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1025/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "1.0.1020"
+    "version": "1.0.1025"
   },
   "linux-ptb": {
     "distro": {
-      "hash": "sha256-8AY6PqUnLPPfjbI4LJQJeYMNI/NIwB7DGQC+9W0ekw4=",
-      "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.225/full.distro"
+      "hash": "sha256-d/QdUw7Dk9VUbLOi6lsYJU22ElAB/Xe2XpEUx2M1n5o=",
+      "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.226/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_cloudsync": {
-        "hash": "sha256-uKWSyQDG/VdByhysOceJtZYHWoUoek0N7zPO1/SY6LI=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.225/discord_cloudsync/1/full.distro",
+        "hash": "sha256-Z3r7cO3sE/YdgnpQyaLHpu3na7v/CZsxkKCnVuMtNnk=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.226/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-VJ3P48d8wBdDxbKAcEjKQ7sHFIAF/QBnj1JKdET5y+Y=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.225/discord_desktop_core/1/full.distro",
+        "hash": "sha256-7y12YdLYQA0+xquZdja+bfKX15TiqvmB9vlU+sunKj4=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.226/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-2kGzMWBCTnjAPfNMPqqwlCKaf3vqBJwgsD5AuCMHjac=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.225/discord_dispatch/1/full.distro",
+        "hash": "sha256-hivM5Sgt0fL2cCgg5GfhsbbAG0KwvcPkB9QXBv27rE8=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.226/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-4OT9XN5zD8iLnV8HOIK8Lu2r09pnipcyxXYJCo0vThw=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.225/discord_erlpack/1/full.distro",
+        "hash": "sha256-cew9vLHZ30So5qMEs6fL1jLVE/FVrwFHrYLxTuudlT0=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.226/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-JTpg4MFkTIvl32nFJO4Aj/ChVyVP+yflNniOdCijy/Q=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.225/discord_game_utils/1/full.distro",
+        "hash": "sha256-gXdch5OEgWEptzJqRnsswA568j/w8Vt5Zi4z0mbLQn0=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.226/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-KTnAEDIMDwnrjK6zJeJz65XEkx9xLW0mArrDakdueSI=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.225/discord_krisp/1/full.distro",
+        "hash": "sha256-1FZwARTPkUqLFMtVHNS/I4nonMGnwcAEKKtgx85x3fA=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.226/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-2dvRJS3Z0IaHJTWS8Fv1KHYRo11czs9oX5DVqsCAqvc=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.225/discord_modules/1/full.distro",
+        "hash": "sha256-qcFNB95uU52/K8Az/6BJ4fRGqX/MsHNqwgNAwm0mgZs=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.226/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_ndi": {
-        "hash": "sha256-q3kYMnNORZqzmfBwLcpgZqggzdDG8sADw0DAAzcJMSY=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.225/discord_ndi/1/full.distro",
+        "hash": "sha256-N75zy3IRyADIudxQEOlONh/sfVTcXWQKH8NEvSG/Xhg=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.226/discord_ndi/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-danowZ7Gmd8yN1I1UAXCUDHFzN9UX3qVJZDoKoLMVzg=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.225/discord_rpc/1/full.distro",
+        "hash": "sha256-Uh+FvzWesljRsgOICH8CIrodr0SRIcwGWwk4MkoemZI=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.226/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-gvHmqve04tbIIW7prKLLPCrEveu4b5YOZ/NN/iExn7s=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.225/discord_spellcheck/1/full.distro",
+        "hash": "sha256-gWHMRyf/h83iJByrGBVFQOn0n7hlPNqsDSn6o6C7Q/Q=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.226/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_sysimg": {
-        "hash": "sha256-E+/vFaZDRJyWibj/R701Bk8UVRY6xXBxmTpKRLnnnM0=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.225/discord_sysimg/1/full.distro",
+        "hash": "sha256-8BAO7R2YP1/+4S+NOuk0BM1n2r3xR5JjiAi+isGJ16M=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.226/discord_sysimg/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-LthjBEehrjZperHkW1767nEuwvk5a6LzjV8O8mEckH4=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.225/discord_utils/1/full.distro",
+        "hash": "sha256-Nh/ygerPKxtn64wgwKn3s7l+u6K6e0/OqRpGwhOQmxc=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.226/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-dQPWbpqJnEHzJWda/NMpv/1VdKEIOkvUO9oIiYwwxRg=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.225/discord_voice/1/full.distro",
+        "hash": "sha256-2nsAYx/lxJID44h6C+HgVS4qHbKfxO3iVMth1UTbq5Y=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.226/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
-        "hash": "sha256-s0YN6VFvWfO3UXiYYGatWYDoUF0TrpbWnTjiK1jkJrg=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.225/discord_zstd/1/full.distro",
+        "hash": "sha256-iMasJBM6qeGdLuTO72jGofk5ElZjUiFUmnh1Ygu9GDo=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.226/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "1.0.225"
+    "version": "1.0.226"
   },
   "linux-stable": {
     "distro": {
@@ -321,288 +321,288 @@
   },
   "osx-canary": {
     "distro": {
-      "hash": "sha256-bExyEQlcbUiaF/M5b+mRl5VLtsdfoBP3iEr4MF+TjMI=",
-      "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/full.distro"
+      "hash": "sha256-eghWY3Gy4OYpthxdZoo7waUACaUmMtyMMGvCs/KxAX4=",
+      "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_cloudsync": {
-        "hash": "sha256-szQA8aD9vlnOt170FGWDjLSnLjtx0Wag5OP5VYLBAiw=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_cloudsync/1/full.distro",
+        "hash": "sha256-umrrYxMK09RFoAupplJ91L+XOQ0kSzGQgn1eAGTQ9P0=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-QbUUl7lysPLizrYUpdCVr7dHEuqvCcuj5aGJK4vz+hM=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_desktop_core/1/full.distro",
+        "hash": "sha256-cCjhI4aL96YM3MPkotuEYPfkHGeh7V7H3h2wc07Zu+0=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-8ePMyZa1HBtod7LJfwcHco04JdxzuqNWGziqdyb7+MY=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_dispatch/1/full.distro",
+        "hash": "sha256-MvBifH/KBlKu/p1qaIWvY+hME7oGc1x8QjlkWkeHQ3g=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-hPWDqxTMUQWD/7nOdoS0ALT8Acn4B/gf2hzqXylcRlk=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_erlpack/1/full.distro",
+        "hash": "sha256-UFSXmF/7IMZmeGyRcWuCP9+EOLe5ccvb3RBYi/al7ko=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-VekxcgxDzVYZHSAGjpNLBf02i9OuiJRlcjZDZaNjG1Y=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_game_utils/1/full.distro",
+        "hash": "sha256-rdV/y24SqzgSS2G3UFFmtttafarGHz4deG8X3rYqttE=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_intents": {
-        "hash": "sha256-/j1Zo/cqfUSwKoXTQJOLBHN3RkTHxdYLzSELQP13vRM=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_intents/1/full.distro",
+        "hash": "sha256-vPS2n8U7myVBJJYNzYblxOpM2msD98BZ4XV3UDYxDOg=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_intents/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-fEcOUv9NHB3ukhMTaF8HoGB70ZCDgLdQxHUXwC/XDHU=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_krisp/1/full.distro",
+        "hash": "sha256-SVVaVvyFYwCrHL07AMSfzRQ2nqHOejKbDG34ECbKbNo=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-R7GaCnnycUaz0m+qDhvj7f2sjGSx+wbCygcG+5MgefE=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_modules/1/full.distro",
+        "hash": "sha256-pYvMSF887rHgiubFuiv18A+Mg+wdbZSQMq3VU15g1w0=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_ndi": {
-        "hash": "sha256-oPpq4nrg8CCQMayent1nxiDbpjAPGVzYhi1czutbct0=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_ndi/1/full.distro",
+        "hash": "sha256-olAWNYQNomYvunUcSeHi140OczbJVMNilXWtO9B0yng=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_ndi/1/full.distro",
         "version": 1
       },
       "discord_notifications": {
-        "hash": "sha256-gK7q1zJpyynJ50b8fNz7d8FiBGeEI7FBZy+MwPtbCSk=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_notifications/1/full.distro",
+        "hash": "sha256-XaRbtet2a2vhbdaGEms3Rfkg+WbEsnRZ+6yvyCt3ke8=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_notifications/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
         "hash": "sha256-5C3ORXGKOHt6xQqlD/Q94dpbALKYG025hJEtXmLroqQ=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_rpc/1/full.distro",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-p+qs9OjUMApWZ7KMlYA+0q/gPe81/TYAdTbzBOecWHw=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_spellcheck/1/full.distro",
+        "hash": "sha256-092vKYebTdU0mDhflV6mM2NH0UyF3onANk3E+ldI+84=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_sysimg": {
-        "hash": "sha256-THn0rP8qzFLtRh3CEJxBR3cMa51Iqw2fdHNOxM1a+wk=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_sysimg/1/full.distro",
+        "hash": "sha256-YPPPLgKVH+oa4npPKN5iuxjhfXrRCiU8lHPJFW2QRKo=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_sysimg/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-wD1YqmDOoBaHpKcHwYGvOLOn/W0JNaXzhlIC70cjslk=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_utils/1/full.distro",
+        "hash": "sha256-z4Dg7mrVeUISM7v0lSSCZhUi1b4his7ZXlSTb/+cek4=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-PiOiWqph+5usdarFLFRkU8GUyr5OsfQO4ri+YS/MDxw=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_voice/1/full.distro",
+        "hash": "sha256-qrvGyaDCF9DjQ8s+eZ6NszDSaf+mhIEkJAq8/BnJKf8=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_webauthn": {
-        "hash": "sha256-9kRLkdMR9BxQdAXtlL7nMao0egxzMr+6s0VNZLsZfM4=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_webauthn/1/full.distro",
+        "hash": "sha256-zKj/8v6ESC4CK+ve0BxiYy940s1lm/D1urEq+HcS6xQ=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_webauthn/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
-        "hash": "sha256-qb3jPFkEt1x56xePO3D5hVqLlrwZfpITEqDL8FTHN4U=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1472/discord_zstd/1/full.distro",
+        "hash": "sha256-CxcPZ+Us4YT/Xc+b1FwG/F+JzQPgj6R4OGD1ZmlJM5c=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "0.0.1472"
+    "version": "0.0.1529"
   },
   "osx-development": {
     "distro": {
-      "hash": "sha256-EynHRfdfZKBrGwQJwqslBHIoKcjKhgJM4CSqyXExm2g=",
-      "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/full.distro"
+      "hash": "sha256-SJb4UOWLXrVAQclTLslA4lii+2ZySW7MVABho9h7HZE=",
+      "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_cloudsync": {
-        "hash": "sha256-1X4g2MSiPEO15IcyhCgqiBlyc3NMid8c+CkHzgyEW/U=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_cloudsync/1/full.distro",
+        "hash": "sha256-ic4lIsCe5qc9h8pcqce9YeN9OWu2zesjGB7C+XzhfUw=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-iP1K0p23PJCV19DsIAkp/5kPBOX+5kYLM/CMgj+gveg=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_desktop_core/1/full.distro",
+        "hash": "sha256-9oFqI3L/aWSZP7+TqJEyf/yZccKHvgb4Jv9EyL22fCY=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-gkQFX+PbsNXRvbEs/6ENEryTKBzXxN4Vtetb5PNkXHo=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_dispatch/1/full.distro",
+        "hash": "sha256-+g9irFjPvAUB/1NvFw1SYEVwjSoGwooa3LzOHaeGu/8=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-PILumQP8mCj325nVps0eg5gBBDuTG+COI8fVo+wsMxI=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_erlpack/1/full.distro",
+        "hash": "sha256-m8NJ7Z3OYC4cjl1kWLB14yX/KA0Re3FRc4ZqnL0rCdE=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-/vXC2V1wUPEr8tvb0g8Ts2OHyT+kEC8jw5zDcboqUrk=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_game_utils/1/full.distro",
+        "hash": "sha256-dK5wv7CQSQsVETUSW1a5fbm7Axua/zot786w4z8loKo=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_intents": {
-        "hash": "sha256-K9EILg2BSHJpio1YlJkZ/Rm0Lsu56vN5os0tgAXUTiM=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_intents/1/full.distro",
+        "hash": "sha256-FdGbQLbIVBITel30lvXSkPoLHo9ChRuduVG9t1jpWh0=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_intents/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-nV5jqHZZ+ulDos3dzQ7bTEyr8dLgGEwidaVYISzAizk=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_krisp/1/full.distro",
+        "hash": "sha256-KuPlr5EnpKI89gZYrnyeUvUGcO0CmhTTp8Es16/Qj8A=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-s67g6aBtRbEloHb43s7wQ/7Y4RnevVt8daOZsIGsVrQ=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_modules/1/full.distro",
+        "hash": "sha256-OMDO1HS9MVlJjsp67+KHILjscMDf+YUCC7RCClbUYBA=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_ndi": {
-        "hash": "sha256-DUprtAcicDYCNmCfQslvs7ebH9LrcymfgNZuJ7+jiPQ=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_ndi/1/full.distro",
+        "hash": "sha256-hvh8W5fJMAL412VlN2AECH5xzOtk5+PYdhXBmlkFn38=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_ndi/1/full.distro",
         "version": 1
       },
       "discord_notifications": {
-        "hash": "sha256-XkVwbuD2t3mD/RIjuwKgYdu6/Yz+jF6W3zNYQhQuSX0=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_notifications/1/full.distro",
+        "hash": "sha256-RnVnhIy6WysJssEmpi3RNwtQPcdFsAFooI8d2luVpDE=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_notifications/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
         "hash": "sha256-biZfY0D/9SKbsXhLtp+NEb+bIA5O8nDiJxM17HBiS2s=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_rpc/1/full.distro",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-C8pKnOppiE3HeBbXu4bS8/llQxcyKMjmBDJK2mn7rcE=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_spellcheck/1/full.distro",
+        "hash": "sha256-6qoWZXzJ+alyyWaSqpRq2QJ61vcQ4NpyxBsDwYCv9Ww=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_sysimg": {
-        "hash": "sha256-5A0btjuAfckA7HgAyQJzRqpAQHVyzSJwoBDKtkPLjMU=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_sysimg/1/full.distro",
+        "hash": "sha256-B0RxZYt9OHqfd6BQJAMcUaiIeIsGWwBmuGvGyzI49xU=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_sysimg/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-sawX9i0B7tzX6r0GA4PJ+tsgzBhMsAYZ3HCWw3gPu7k=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_utils/1/full.distro",
+        "hash": "sha256-FsBJt9toXQoI8KJqhPakUFONB2NTnsXa8zXz3TXIWNM=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-fe8zil8+yFj9s02mtgZEh5QEqn1bCwv+RWdRYfbwJ8A=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_voice/1/full.distro",
+        "hash": "sha256-OBsOt/kNl9Fe3kW+hRzns/tmzdFccs6mwzhfiqXSD1Y=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_webauthn": {
-        "hash": "sha256-sOXlbg3tjUfdjCvNkL53gDLeWCQHZTBylWTjGivijbU=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_webauthn/1/full.distro",
+        "hash": "sha256-C1JpqPgQqIDkry8g8TMOrDot3qPjIx5u7inLNutARnU=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_webauthn/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
-        "hash": "sha256-GoqSv3eG3j8Aw2ElCufxWwbpTOnxs54+U7zwzBWbWEw=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1034/discord_zstd/1/full.distro",
+        "hash": "sha256-0XznV2ich2hoBsl190NFwle49gpx2kfeP/t8JQmugrU=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "1.0.1034"
+    "version": "1.0.1035"
   },
   "osx-ptb": {
     "distro": {
-      "hash": "sha256-ah5lcSDN045RQMM51OGyz1ueV4syFzFAcGXLrC01QBY=",
-      "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.269/full.distro"
+      "hash": "sha256-JcNrICgKDo53C3lp1LpgATF2rmv1jfSgWv4kPXiYgjA=",
+      "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_cloudsync": {
-        "hash": "sha256-uSt4iqG0BRJ97BTw9aOjtVo0z4ZhFTAWTSGBZnWkCNg=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.269/discord_cloudsync/1/full.distro",
+        "hash": "sha256-F/RQMW8zm0DtQa5Ypqw1QsbExL/JuBmTmVEGddUpLUg=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-VJ3P48d8wBdDxbKAcEjKQ7sHFIAF/QBnj1JKdET5y+Y=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.269/discord_desktop_core/1/full.distro",
+        "hash": "sha256-7y12YdLYQA0+xquZdja+bfKX15TiqvmB9vlU+sunKj4=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-mDXfT3m0ejA2ZcMKJp4FyylDEtho4gpsMGTegqbsbMg=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.269/discord_dispatch/1/full.distro",
+        "hash": "sha256-6knjyvmUEROKoCzIXFOSCQBywJtXzbFGi5QqaTXraL8=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-78TeoZfQMs0DBpQ70J+9+KC1ZCCV+tUFJ5r1nx/GvSY=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.269/discord_erlpack/1/full.distro",
+        "hash": "sha256-MM/pmX9tb+Q3Wb2F28WEtySbvOIk502wJAhvu1aa0Hs=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-Uy5+T/L9OEOA5yusIkJpy70bY4bzJ7nppIB9Mle0w8M=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.269/discord_game_utils/1/full.distro",
+        "hash": "sha256-x1Fqzdig/OifmHukKH9DLoJFij2dEPUuWjpjo/9smgw=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_intents": {
-        "hash": "sha256-7w6fg+7owWhHy4aAQ9F8YathJNjN5SpMLlfRak3/DZ0=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.269/discord_intents/1/full.distro",
+        "hash": "sha256-oyDImguvTM50KHi07R1JtJB0lfT6XNSj+YAOFTNNLgc=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_intents/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-P78aFNZ+5LdbOZ/ba4VWNpOooji3nD9+UKmw5bEr3Ug=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.269/discord_krisp/1/full.distro",
+        "hash": "sha256-iuf7U7X8tSt0a0NyxU0shkESJTx8SxQJPnfOzJvIhXQ=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-0sV0fUzzPigBgBjcOw5xvBX2u4mfk22EBHMqtYnUksE=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.269/discord_modules/1/full.distro",
+        "hash": "sha256-HxH5H9Ocq3b1BqrmMyng+LyW7xOMPljZaqyyBcdDYCg=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_ndi": {
-        "hash": "sha256-+r6qTJexjjPDJhh6k+uUu+sDBSsdr3xI1Nc1FMHw7TQ=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.269/discord_ndi/1/full.distro",
+        "hash": "sha256-nkP2+XBoNwrf0HYTLqKzI/CfcSUphenPzScum1/7KIg=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_ndi/1/full.distro",
         "version": 1
       },
       "discord_notifications": {
-        "hash": "sha256-bemPfgUqFlfoB/NFp9Ao/eijkvw1qhIPLJcazUjVCoc=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.269/discord_notifications/1/full.distro",
+        "hash": "sha256-YE9/lBoAJmTq50KkqQn6TCKwfozjwUM0K2DndwRqm1o=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_notifications/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
         "hash": "sha256-j322UYKhsgAYkCLb4pRrIxRhP6jjYljvcz+CMNaHTUk=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.269/discord_rpc/1/full.distro",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-t7xuI9AwdFSjStB0jyUA3iYRfP/G2x3kr1dpGEbyEak=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.269/discord_spellcheck/1/full.distro",
+        "hash": "sha256-ZZ/CjyvMxcVQkqE9go1ixWK77xyyhXWSNr9+WF3yaKM=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_sysimg": {
-        "hash": "sha256-1VwTRiqsPd3Xloi+sG/UdTFeoArCwrLkRegF9rUCalY=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.269/discord_sysimg/1/full.distro",
+        "hash": "sha256-CY2gDg6O4MBA11TPVF7k67cfR8d6Aiy9MNGSEBEzzqA=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_sysimg/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-htOQcfSyG6NYimsLF9rBhL7aa4aEAiny+bkrSeOitWY=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.269/discord_utils/1/full.distro",
+        "hash": "sha256-/eNtI+vj44xXTu9yU7dfjJF6WtPZ0JcQoggrGr7Fe/Y=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-/3OG1Gh+6IU7qrCrjWTiZQHsZZpWdcDTOS/MyojxAUk=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.269/discord_voice/1/full.distro",
+        "hash": "sha256-60nzoFV/To5gXv4MgprycB4mkhtDe73umJbRFhv7cw0=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_webauthn": {
-        "hash": "sha256-qMMAsyvuG5jK/bS1iXuf8c0ubqzP89aM+3Q3Dtn0DBk=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.269/discord_webauthn/1/full.distro",
+        "hash": "sha256-oQKOKVrhOwskrPsRiszUlUmAwFJYi9JW3P87Xka+bjY=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_webauthn/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
-        "hash": "sha256-5vAsII3lEsteuTVrsCWuGEZEzybStJ758l3tvhaKRo4=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.269/discord_zstd/1/full.distro",
+        "hash": "sha256-ccRvO9yLPoZ13kdXwAVSYpziU43ySKTHLMWtgn9vt8E=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "0.0.269"
+    "version": "0.0.270"
   },
   "osx-stable": {
     "distro": {
