From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: 1.0.168 -> 1.0.171
Date: Sun, 29 Nov 2026 15:29:45 +0000
Message-ID: <595084.patch.47981abd41a6@nixpkgs.nixlore.dev>
In-Reply-To: <595084@nixpkgs.nixlore.dev>
References: <595084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595084/commits/47981abd41a6fa2175dd3b680e55285ed2487492
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0798a7f685e3f20aa597582e5abf1302c5ae9823)
---
 pkgs/by-name/di/discord/sources.json | 546 +++++++++++++--------------
 1 file changed, 273 insertions(+), 273 deletions(-)

diff --git a/pkgs/by-name/di/discord/sources.json b/pkgs/by-name/di/discord/sources.json
index 6e3867685968..44b674b8c6ad 100644
--- a/pkgs/by-name/di/discord/sources.json
+++ b/pkgs/by-name/di/discord/sources.json
@@ -1,702 +1,702 @@
 {
   "linux-canary": {
     "distro": {
-      "hash": "sha256-ZzdbGz+DtykN6F8CpquHbCX5D1V/ygc5GMETysAuel0=",
-      "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2475/full.distro"
+      "hash": "sha256-lAcqi6JpNs+1bYB+lt+6doQxJQ+j0omsXX8j5We4wuc=",
+      "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2516/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_cloudsync": {
-        "hash": "sha256-XI0Alir3hj9ns6UkCcavaRMSS6Sc6RuWBoJhNJZUHYw=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2475/discord_cloudsync/1/full.distro",
+        "hash": "sha256-95teEl0VcqUnBY6zgFhQnFxA7G6d/PrC2FZ82fC8xdI=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2516/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-cCjhI4aL96YM3MPkotuEYPfkHGeh7V7H3h2wc07Zu+0=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2475/discord_desktop_core/1/full.distro",
+        "hash": "sha256-LGxDGM2ETTIIy4mDrfUmGol0djwOfVjTPRQQgRfEvAQ=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2516/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-PFWNIVMwLyBxZQGMHGj34kj/r5z+HN673rD44uBI9b0=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2475/discord_dispatch/1/full.distro",
+        "hash": "sha256-i0qEztNFvWnKZlXCuuvh/5zik6EPgK4VjP6JDDufbLs=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2516/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-gmnS1gB2VYlT7C6huP9NX4Fp1f6n1MRDRqydyoBRqN4=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2475/discord_erlpack/1/full.distro",
+        "hash": "sha256-nkkPuQkVEsZQJN1gwnM2h/pkQsONgxUjuJmwn41k+m0=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2516/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-cQcDbs+mgRa6R61O3Rle3PPIJj6nK7hMlwYz6jq/AMs=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2475/discord_game_utils/1/full.distro",
+        "hash": "sha256-ago3QZZAfzku0QSjDKWsKXAgSLp1DnGjbZMfUkEVojg=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2516/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-yE1BDHEgpAqD6uWsZKhYS2Z4Qd41MxLDfWDqMazAx4k=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2475/discord_krisp/1/full.distro",
+        "hash": "sha256-dqZwPCwsFH8VlfgHFLD3tjMzis3QanWWWO6o/H+6jjQ=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2516/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-3J/2FXo8Xq/r/BlO1VfrJaGvOuhYniBwyQeNKgHeULY=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2475/discord_modules/1/full.distro",
+        "hash": "sha256-2PPVldvw9jfvkAETePO20fONXBQLVz+oW0T6fwPjcrc=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2516/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_ndi": {
-        "hash": "sha256-r9AuD50aUUU4+2bJfDvj/j+WqLUWjP6WdIIFFkBgJx0=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2475/discord_ndi/1/full.distro",
+        "hash": "sha256-HWyHmqZ2+QkoKKiu8IwTs5xtURASWhe49ffsuzm1HZ0=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2516/discord_ndi/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-EBRBLDKkobcFba/l110ol7eA1VWx4r0A779Mv1ksto0=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2475/discord_rpc/1/full.distro",
+        "hash": "sha256-c9O2DBWgRWVtXS0DSQSXWWgTHa4djgSMPnI+Qtxyyjw=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2516/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-OKZB29DeZ7WgSMykrSWuEWKvly+llwizJXt2pHtuxzA=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2475/discord_spellcheck/1/full.distro",
+        "hash": "sha256-yaGkwMF2pFYmBvEWDddylIf05nos4jAVOggm43i0gmg=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2516/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_sysimg": {
-        "hash": "sha256-x/EUPzTqQrfymdRII9O0pV0y5Aft8kKHAgXHW3lli0s=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2475/discord_sysimg/1/full.distro",
+        "hash": "sha256-jKMudKxqw83LVQoT8rYOMaM2kHZoEqZYN5njx96zN9Y=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2516/discord_sysimg/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-1i3eyr96lHvQD9s49E53Jr9rHNk5Ket1YNGOCb9vT58=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2475/discord_utils/1/full.distro",
-        "version": 1
+        "hash": "sha256-ILWV9DdlkT0+yg4pjq+HbUy+5JDNwRyOAgLMrEE1U3k=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2516/discord_utils/6/full.distro",
+        "version": 6
       },
       "discord_voice": {
-        "hash": "sha256-3m2EQanD0Sj/1tu00E/+VmHBKsnl0gqWvOuw6/7roVI=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2475/discord_voice/1/full.distro",
-        "version": 1
+        "hash": "sha256-mW/2T2XCkK2JpP2Ri7Hd4FdIgq5lz5OPIKYF8jyScKA=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2516/discord_voice/3/full.distro",
+        "version": 3
       },
       "discord_zstd": {
         "hash": "sha256-WdpqyTAvE6m/85xocvS/wjAAyaSXT9u+tlm7bWbwaws=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2475/discord_zstd/1/full.distro",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.2516/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "1.0.2475"
+    "version": "1.0.2516"
   },
   "linux-development": {
     "distro": {
-      "hash": "sha256-fMJuRnqn8KMOG2RN1SATFe5j8Mg+HzjXn4kaZwA2c1E=",
-      "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1025/full.distro"
+      "hash": "sha256-UgvZS9byoc762INmOtmOf5g9yESw528AYy10OlJmkTw=",
+      "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1026/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_cloudsync": {
-        "hash": "sha256-YACmBxN0/boHzVthwZvnoQbK4WtZf+x3GXf2OWV2DME=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1025/discord_cloudsync/1/full.distro",
+        "hash": "sha256-x0x7ZpEmE3cHlyTPbHdFVUfsjvQY9b1MEQd0NQtB790=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1026/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-9oFqI3L/aWSZP7+TqJEyf/yZccKHvgb4Jv9EyL22fCY=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1025/discord_desktop_core/1/full.distro",
+        "hash": "sha256-mRdSZMbnyzIUAhDZVkG8TcRksR+PAPidAuZOnD3g2q0=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1026/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-uOGmPp92o5M4LIk5Cw71miBe2jv5HJWutI6O8Th8IcU=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1025/discord_dispatch/1/full.distro",
+        "hash": "sha256-ulGRgK1x7dxvF81Sfy7lm+OLl7Mxb/q0tvjajoaYlpM=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1026/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-aCZxkvs6LViE7o9BUuA2UOCeEV5XptBg4fnaTM8YwzA=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1025/discord_erlpack/1/full.distro",
+        "hash": "sha256-Hra5/mrPsp3PgV9hjM7WiVaCVWKDHbx+nY/2lOm60Fo=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1026/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-ZUq/zXYzKBX8GGzIkw9smGGMGBacb0rKIxKD95aZmb0=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1025/discord_game_utils/1/full.distro",
+        "hash": "sha256-HtssIqqOWGXQbb71aqcRos6Yk00qsvAU2zLTrJuIkjE=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1026/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-9Ka8510RnQIevZ9ACAkIMkSm5c2/0dOQc0EKndB9x7w=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1025/discord_krisp/1/full.distro",
+        "hash": "sha256-KRgN3aCBbjIJ8dJWnZQuaTM96FHYr9Y8E/o0kGZc1I8=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1026/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-BcWIpB+qWfrQ9gAPJbgHAhHJX9YaKSSMEdhgfQl7vFg=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1025/discord_modules/1/full.distro",
+        "hash": "sha256-g3KxGy+DK4URK0F0v4BjEmx2dMqAL1GLNm7iGiGbLNg=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1026/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_ndi": {
-        "hash": "sha256-zSEMUbTTWrimNTKdQlhb1Yl+uJcDgfvKqzBBDOae8x8=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1025/discord_ndi/1/full.distro",
+        "hash": "sha256-NvG22Ql53mUu36dWfMmrtA82KH/gTGnNWhJbasB5qM8=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1026/discord_ndi/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-D0jhICBQZ6Lh2sjUoqRfrEUUv+H/pZkGuddVT/HttYs=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1025/discord_rpc/1/full.distro",
+        "hash": "sha256-HbIz1XgmWOk7vKpF9kQLmOoWrHBCBgXJjJ2sJALOIRs=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1026/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-lkwpPyFZWNDk/CgWPI/vSswkLOJFduj8FHpeqR8mF38=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1025/discord_spellcheck/1/full.distro",
+        "hash": "sha256-jTzi+Z4OgGhKHS/8MxRAIPMWCcv1BkPpc56bz/2G/6M=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1026/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_sysimg": {
-        "hash": "sha256-ZZpGsPfcYStrvmfD7Ug6U3OOLOB6Gd5N7c2ftWGldqE=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1025/discord_sysimg/1/full.distro",
+        "hash": "sha256-PDJv/UD91JOA5kgnjzikDdrukk/j8v+EmmZB8j7v3F8=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1026/discord_sysimg/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-liMN2e/odon/wL9Z8ZIRVdndm0wfPsQWX5Pt5a+YrkI=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1025/discord_utils/1/full.distro",
+        "hash": "sha256-jnARfI2e5trq8aIHN9vbS4ZQqpj8sa1lHwOXrsitFAs=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1026/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-bDULfxLvFs0SGgWXHaPcaTjRRjUvpN3xBcaA9ipSqtk=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1025/discord_voice/1/full.distro",
+        "hash": "sha256-1knzJT3bBU1kUjC0tdsVWfFC/+UmVGhLWXeptIJ420I=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1026/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
         "hash": "sha256-MBbv45wf7NlxpQVsTz4KJwNBpB++kbUrMvaQWpNfjFc=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1025/discord_zstd/1/full.distro",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1026/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "1.0.1025"
+    "version": "1.0.1026"
   },
   "linux-ptb": {
     "distro": {
-      "hash": "sha256-d/QdUw7Dk9VUbLOi6lsYJU22ElAB/Xe2XpEUx2M1n5o=",
-      "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.226/full.distro"
+      "hash": "sha256-8jKcYBLoWU87bZ4Wv6/xm0ooZx5aS0Vw7iFmLYnvN0Y=",
+      "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.230/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_cloudsync": {
-        "hash": "sha256-Z3r7cO3sE/YdgnpQyaLHpu3na7v/CZsxkKCnVuMtNnk=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.226/discord_cloudsync/1/full.distro",
+        "hash": "sha256-6gfX1t2HtvySdN5UIKcYaHsRJtjLAx6TWUdR7Aki0VM=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.230/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-7y12YdLYQA0+xquZdja+bfKX15TiqvmB9vlU+sunKj4=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.226/discord_desktop_core/1/full.distro",
+        "hash": "sha256-jBq60ssBrNuO9bMBioM00ucoaQQDaHQte96XgHKexoQ=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.230/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-hivM5Sgt0fL2cCgg5GfhsbbAG0KwvcPkB9QXBv27rE8=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.226/discord_dispatch/1/full.distro",
+        "hash": "sha256-f2mV1JebJsuOMU8KXEljW/Ro0ni2dW5ZqiXa6T+TKzM=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.230/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-cew9vLHZ30So5qMEs6fL1jLVE/FVrwFHrYLxTuudlT0=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.226/discord_erlpack/1/full.distro",
+        "hash": "sha256-Au0HVbXjs0RI5b9e/jSeONGQlHmlwvglnSS0SncwmbM=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.230/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-gXdch5OEgWEptzJqRnsswA568j/w8Vt5Zi4z0mbLQn0=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.226/discord_game_utils/1/full.distro",
+        "hash": "sha256-wPJKVpSFLsBQbG0h9JtfuhvCvZsCw4ILegxWZo9EqzA=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.230/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-1FZwARTPkUqLFMtVHNS/I4nonMGnwcAEKKtgx85x3fA=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.226/discord_krisp/1/full.distro",
+        "hash": "sha256-K4+k95p4owj2kAXzD5HjudSnxSBj6DtBCPFyVwhevCk=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.230/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-qcFNB95uU52/K8Az/6BJ4fRGqX/MsHNqwgNAwm0mgZs=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.226/discord_modules/1/full.distro",
+        "hash": "sha256-D/m6AR2t1TgZkZ5EXUH3rcx5kjyOcUoMtMX+Vc2TYgM=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.230/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_ndi": {
-        "hash": "sha256-N75zy3IRyADIudxQEOlONh/sfVTcXWQKH8NEvSG/Xhg=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.226/discord_ndi/1/full.distro",
+        "hash": "sha256-AB3eVrBTjmGnyDO56GGT9lMuVVygfrePm+/2uyiNHfg=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.230/discord_ndi/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-Uh+FvzWesljRsgOICH8CIrodr0SRIcwGWwk4MkoemZI=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.226/discord_rpc/1/full.distro",
+        "hash": "sha256-lEDCJ2b72tvWlswLZDRxr59aqCJA0uck1Hxs84xhAJI=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.230/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-gWHMRyf/h83iJByrGBVFQOn0n7hlPNqsDSn6o6C7Q/Q=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.226/discord_spellcheck/1/full.distro",
+        "hash": "sha256-YPQrF1eN0RPx91N3J/oVDZAFAhVLlyEytUOfgdYtrIE=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.230/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_sysimg": {
-        "hash": "sha256-8BAO7R2YP1/+4S+NOuk0BM1n2r3xR5JjiAi+isGJ16M=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.226/discord_sysimg/1/full.distro",
+        "hash": "sha256-apMHy6lC0zbvUgsPAttGmX1G27JXFZq4NELA6msFRZM=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.230/discord_sysimg/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-Nh/ygerPKxtn64wgwKn3s7l+u6K6e0/OqRpGwhOQmxc=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.226/discord_utils/1/full.distro",
+        "hash": "sha256-2RHMYdu4C0bDOggss1884e6JUcG0SEt1y9Ku7Ureah4=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.230/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-2nsAYx/lxJID44h6C+HgVS4qHbKfxO3iVMth1UTbq5Y=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.226/discord_voice/1/full.distro",
+        "hash": "sha256-4aWyETwWqJnGJowhrfTs6J/tsL7YKfufPoHJdnynjRA=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.230/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
         "hash": "sha256-iMasJBM6qeGdLuTO72jGofk5ElZjUiFUmnh1Ygu9GDo=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.226/discord_zstd/1/full.distro",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.230/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "1.0.226"
+    "version": "1.0.230"
   },
   "linux-stable": {
     "distro": {
-      "hash": "sha256-rlIVKuhx5KF81QMldCO+cxlgU95vSep3H03Bix18hHI=",
-      "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.168/full.distro"
+      "hash": "sha256-76ITKcGy7Ld0PG5aJ7g6HIpsX9zioTy4EC8rJBER3f8=",
+      "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.171/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_cloudsync": {
-        "hash": "sha256-uKWSyQDG/VdByhysOceJtZYHWoUoek0N7zPO1/SY6LI=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.168/discord_cloudsync/1/full.distro",
+        "hash": "sha256-6gfX1t2HtvySdN5UIKcYaHsRJtjLAx6TWUdR7Aki0VM=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.171/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-VJ3P48d8wBdDxbKAcEjKQ7sHFIAF/QBnj1JKdET5y+Y=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.168/discord_desktop_core/1/full.distro",
+        "hash": "sha256-Sc7TKBhrNTjY8tdLy0vMMzf9Xj6Fv9Z26dMVzmvNS/U=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.171/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-2kGzMWBCTnjAPfNMPqqwlCKaf3vqBJwgsD5AuCMHjac=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.168/discord_dispatch/1/full.distro",
+        "hash": "sha256-f2mV1JebJsuOMU8KXEljW/Ro0ni2dW5ZqiXa6T+TKzM=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.171/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-4OT9XN5zD8iLnV8HOIK8Lu2r09pnipcyxXYJCo0vThw=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.168/discord_erlpack/1/full.distro",
+        "hash": "sha256-A+nySAXnItBSUZ+Y1z28D7am3dWdfyja97T+A0bQoEQ=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.171/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-JTpg4MFkTIvl32nFJO4Aj/ChVyVP+yflNniOdCijy/Q=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.168/discord_game_utils/1/full.distro",
+        "hash": "sha256-2a34aUMPQFrjQnghSfmLUmP1DYvyGDHH3nlA58WvTFg=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.171/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-KTnAEDIMDwnrjK6zJeJz65XEkx9xLW0mArrDakdueSI=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.168/discord_krisp/1/full.distro",
+        "hash": "sha256-z0vyAmieGMl7JrXogNAE4FH5llNATtkvxI3LvyvsBpw=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.171/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-2dvRJS3Z0IaHJTWS8Fv1KHYRo11czs9oX5DVqsCAqvc=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.168/discord_modules/1/full.distro",
+        "hash": "sha256-VVOpqnVexW1yBhgmLVkpyUuZPnnwu3D8fnwE90FqbDM=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.171/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_ndi": {
-        "hash": "sha256-q3kYMnNORZqzmfBwLcpgZqggzdDG8sADw0DAAzcJMSY=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.168/discord_ndi/1/full.distro",
+        "hash": "sha256-DboTmnFOUO00uI9iSzrPBe32247FMcg/rqui/c8O9kI=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.171/discord_ndi/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-wBtbFEdLROognVpQf6abxU8VCfKb4KNY79oZzFiTenA=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.168/discord_rpc/1/full.distro",
+        "hash": "sha256-5EJF78CuJAt8hFKIbxnEyztwmisCiRwFTgBVtH8JS/g=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.171/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-8Ow/cgS7uesrveChBauFLdfAEslaqM/2uhhL7bvhF54=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.168/discord_spellcheck/1/full.distro",
+        "hash": "sha256-d7C/TVMo5rq1N8v29nUlvKBhUoQbXR/u/64an+tC+Lk=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.171/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_sysimg": {
-        "hash": "sha256-E+/vFaZDRJyWibj/R701Bk8UVRY6xXBxmTpKRLnnnM0=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.168/discord_sysimg/1/full.distro",
+        "hash": "sha256-apMHy6lC0zbvUgsPAttGmX1G27JXFZq4NELA6msFRZM=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.171/discord_sysimg/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-LthjBEehrjZperHkW1767nEuwvk5a6LzjV8O8mEckH4=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.168/discord_utils/1/full.distro",
+        "hash": "sha256-Ey9Mx4gO2oodnXCeRyu7TKdhk5EET9TaVTQbW8MztlQ=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.171/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-5f9ipb8fkfynL0O6eVQtBZbbIR0W2H6ELVWrAeBAQI0=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.168/discord_voice/1/full.distro",
+        "hash": "sha256-rEBf6aYWLBu5v5u62op+ecmI7QHvwNRN1w62z26TZRA=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.171/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
-        "hash": "sha256-s0YN6VFvWfO3UXiYYGatWYDoUF0TrpbWnTjiK1jkJrg=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.168/discord_zstd/1/full.distro",
+        "hash": "sha256-iMasJBM6qeGdLuTO72jGofk5ElZjUiFUmnh1Ygu9GDo=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.171/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "1.0.168"
+    "version": "1.0.171"
   },
   "osx-canary": {
     "distro": {
-      "hash": "sha256-eghWY3Gy4OYpthxdZoo7waUACaUmMtyMMGvCs/KxAX4=",
-      "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/full.distro"
+      "hash": "sha256-GtjaTTBzObZ5frwtVuuL/l6orX4vysY836+bBS5MDaU=",
+      "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1598/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_cloudsync": {
-        "hash": "sha256-umrrYxMK09RFoAupplJ91L+XOQ0kSzGQgn1eAGTQ9P0=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_cloudsync/1/full.distro",
+        "hash": "sha256-vuoZoPH/bAULIncIJkF+ZOby2Ir1NIprNEf+Rpg7/00=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1598/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-cCjhI4aL96YM3MPkotuEYPfkHGeh7V7H3h2wc07Zu+0=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_desktop_core/1/full.distro",
+        "hash": "sha256-LGxDGM2ETTIIy4mDrfUmGol0djwOfVjTPRQQgRfEvAQ=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1598/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-MvBifH/KBlKu/p1qaIWvY+hME7oGc1x8QjlkWkeHQ3g=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_dispatch/1/full.distro",
+        "hash": "sha256-77yHNm4MQDk/bSsPPfn7HOfFbM3rBdmgNKULuxY/KzA=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1598/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-UFSXmF/7IMZmeGyRcWuCP9+EOLe5ccvb3RBYi/al7ko=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_erlpack/1/full.distro",
+        "hash": "sha256-CLFU8ibGDtUq0lmOcfaa7W28L04oK+AtjDvy6jPgC1Y=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1598/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-rdV/y24SqzgSS2G3UFFmtttafarGHz4deG8X3rYqttE=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_game_utils/1/full.distro",
+        "hash": "sha256-xcefwwflpqsiF6tX2IJJ7LXn1I+8/32O7L/zozaLHjQ=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1598/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_intents": {
-        "hash": "sha256-vPS2n8U7myVBJJYNzYblxOpM2msD98BZ4XV3UDYxDOg=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_intents/1/full.distro",
+        "hash": "sha256-h0WeXV8Y+OTi4w1z5jjZQuOchJ9HNE5nEY/GBSGsJxE=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1598/discord_intents/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-SVVaVvyFYwCrHL07AMSfzRQ2nqHOejKbDG34ECbKbNo=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_krisp/1/full.distro",
+        "hash": "sha256-+FoXD7UwENI2qQ7H5RF8ni9FDH1aabcXYOf4/kFKzOk=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1598/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-pYvMSF887rHgiubFuiv18A+Mg+wdbZSQMq3VU15g1w0=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_modules/1/full.distro",
+        "hash": "sha256-bFYEb7e20G3FIGT/PB6r64a5kPHXOFA8Y83glHBD5ao=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1598/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_ndi": {
-        "hash": "sha256-olAWNYQNomYvunUcSeHi140OczbJVMNilXWtO9B0yng=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_ndi/1/full.distro",
+        "hash": "sha256-FG1bm4PDoUOev+YcVLGHytg9WVqHFIR9Dv5XzH5b6J4=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1598/discord_ndi/1/full.distro",
         "version": 1
       },
       "discord_notifications": {
-        "hash": "sha256-XaRbtet2a2vhbdaGEms3Rfkg+WbEsnRZ+6yvyCt3ke8=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_notifications/1/full.distro",
+        "hash": "sha256-FQVLjvVISWhJpAUoVIvYfu0o68KsSir5Waow4zAYTK8=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1598/discord_notifications/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-5C3ORXGKOHt6xQqlD/Q94dpbALKYG025hJEtXmLroqQ=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_rpc/1/full.distro",
+        "hash": "sha256-K03NooaSD92O98O3uU2Cw1CBjZ+yBT/uKar66VxHE2s=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1598/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-092vKYebTdU0mDhflV6mM2NH0UyF3onANk3E+ldI+84=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_spellcheck/1/full.distro",
+        "hash": "sha256-MNafjOqyQgPKcnptr97Pcw48D+S0mzX79Q8tMGx5buo=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1598/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_sysimg": {
-        "hash": "sha256-YPPPLgKVH+oa4npPKN5iuxjhfXrRCiU8lHPJFW2QRKo=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_sysimg/1/full.distro",
+        "hash": "sha256-6Ekn6ZjBAF1+l/3ssb8pTQvJQ3ynIQXMXtydQ223NZ8=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1598/discord_sysimg/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-z4Dg7mrVeUISM7v0lSSCZhUi1b4his7ZXlSTb/+cek4=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_utils/1/full.distro",
-        "version": 1
+        "hash": "sha256-eP/7jzuN0F2GtknNQuUxAMztEqpEGgARONjxsPK9Q34=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1598/discord_utils/6/full.distro",
+        "version": 6
       },
       "discord_voice": {
-        "hash": "sha256-qrvGyaDCF9DjQ8s+eZ6NszDSaf+mhIEkJAq8/BnJKf8=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_voice/1/full.distro",
-        "version": 1
+        "hash": "sha256-nvpKxAvEBtqiQCsB+ckFC5OYAPZcRDXKev9640mKKJk=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1598/discord_voice/3/full.distro",
+        "version": 3
       },
       "discord_webauthn": {
-        "hash": "sha256-zKj/8v6ESC4CK+ve0BxiYy940s1lm/D1urEq+HcS6xQ=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_webauthn/1/full.distro",
+        "hash": "sha256-Rn8uHJTukt78DPQuEGbvIN/+dnqftpwCBxrzN2mm7eo=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1598/discord_webauthn/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
-        "hash": "sha256-CxcPZ+Us4YT/Xc+b1FwG/F+JzQPgj6R4OGD1ZmlJM5c=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1529/discord_zstd/1/full.distro",
+        "hash": "sha256-HXnL0UZtsZrqx+DgTr37SV/WSb1vY6/tg1pfVPoSpro=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1598/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "0.0.1529"
+    "version": "0.0.1598"
   },
   "osx-development": {
     "distro": {
-      "hash": "sha256-SJb4UOWLXrVAQclTLslA4lii+2ZySW7MVABho9h7HZE=",
-      "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/full.distro"
+      "hash": "sha256-AfnDMJBH74A/EH/ArmDAWkM2oxs6eHio7Cj9iIJLQMc=",
+      "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1043/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_cloudsync": {
-        "hash": "sha256-ic4lIsCe5qc9h8pcqce9YeN9OWu2zesjGB7C+XzhfUw=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_cloudsync/1/full.distro",
+        "hash": "sha256-z7MFrq5Vpd7cJv4GwAml0mDrgtHKkT2Mz/lwPp7H4Tw=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1043/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-9oFqI3L/aWSZP7+TqJEyf/yZccKHvgb4Jv9EyL22fCY=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_desktop_core/1/full.distro",
+        "hash": "sha256-PSIG+w3ZrwBIPF7jNIm4MRAljsvdS9/nn2o4Dwy5qBQ=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1043/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-+g9irFjPvAUB/1NvFw1SYEVwjSoGwooa3LzOHaeGu/8=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_dispatch/1/full.distro",
+        "hash": "sha256-VcAM2ED+0Knio35lwfDRqr3dwROPJIps25BEe2aJa1k=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1043/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-m8NJ7Z3OYC4cjl1kWLB14yX/KA0Re3FRc4ZqnL0rCdE=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_erlpack/1/full.distro",
+        "hash": "sha256-puS8QF6tktMeOgd7HeavXeeNvJiYIHPiBQ/vEMlk6qY=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1043/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-dK5wv7CQSQsVETUSW1a5fbm7Axua/zot786w4z8loKo=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_game_utils/1/full.distro",
+        "hash": "sha256-hccTTLpbRiw0/dJrwHH5K2tVHjZJ6Tt6samnGg063mE=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1043/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_intents": {
-        "hash": "sha256-FdGbQLbIVBITel30lvXSkPoLHo9ChRuduVG9t1jpWh0=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_intents/1/full.distro",
+        "hash": "sha256-dO/aBKXcS3HS50siSC52CkWrSMw3/1ky8be19tPaP8s=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1043/discord_intents/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-KuPlr5EnpKI89gZYrnyeUvUGcO0CmhTTp8Es16/Qj8A=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_krisp/1/full.distro",
+        "hash": "sha256-NdW0UNNaPAHDzdDAV1dpa6Zm6Dd4qKXdWI2h3bPpRCs=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1043/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-OMDO1HS9MVlJjsp67+KHILjscMDf+YUCC7RCClbUYBA=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_modules/1/full.distro",
+        "hash": "sha256-GI4is0EjYhZkb+OrmYeQQS/IvZAlRud/6DlBybwQIFo=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1043/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_ndi": {
-        "hash": "sha256-hvh8W5fJMAL412VlN2AECH5xzOtk5+PYdhXBmlkFn38=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_ndi/1/full.distro",
+        "hash": "sha256-76pXm6/KdrR7+8QItNglmY0JqHFyx/vWHjGkUFOTZRs=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1043/discord_ndi/1/full.distro",
         "version": 1
       },
       "discord_notifications": {
-        "hash": "sha256-RnVnhIy6WysJssEmpi3RNwtQPcdFsAFooI8d2luVpDE=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_notifications/1/full.distro",
+        "hash": "sha256-6zlkYTxTwj/AsXjxXa+Kn9OA2Uk03sOMv8nS7wOrVWs=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1043/discord_notifications/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-biZfY0D/9SKbsXhLtp+NEb+bIA5O8nDiJxM17HBiS2s=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_rpc/1/full.distro",
+        "hash": "sha256-q9Aq+h92N5ZtvYkCg2UpQyhcGbj3VflX71QqLTNc73c=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1043/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-6qoWZXzJ+alyyWaSqpRq2QJ61vcQ4NpyxBsDwYCv9Ww=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_spellcheck/1/full.distro",
+        "hash": "sha256-DqmjR+A5R8uAta1Wk51iFBVcq+ph9ATYkQPdFJPo/XM=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1043/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_sysimg": {
-        "hash": "sha256-B0RxZYt9OHqfd6BQJAMcUaiIeIsGWwBmuGvGyzI49xU=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_sysimg/1/full.distro",
+        "hash": "sha256-QObrgafS0OvztNibiRdFja2oN593UhqQ89h3whmArtI=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1043/discord_sysimg/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-FsBJt9toXQoI8KJqhPakUFONB2NTnsXa8zXz3TXIWNM=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_utils/1/full.distro",
+        "hash": "sha256-Ce/y5FjcW9F0eazwX1PB/WC5nnr41jI92argpedgpoY=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1043/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-OBsOt/kNl9Fe3kW+hRzns/tmzdFccs6mwzhfiqXSD1Y=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_voice/1/full.distro",
+        "hash": "sha256-lmx9SBuGBUP/HBSFwYCxK9fRdQMTwDVfpl0aUKvhsPk=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1043/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_webauthn": {
-        "hash": "sha256-C1JpqPgQqIDkry8g8TMOrDot3qPjIx5u7inLNutARnU=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_webauthn/1/full.distro",
+        "hash": "sha256-wSzccRYg7WPfkgxYuqyxy90AlXW/d+QaDBK3p/A2v00=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1043/discord_webauthn/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
-        "hash": "sha256-0XznV2ich2hoBsl190NFwle49gpx2kfeP/t8JQmugrU=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1035/discord_zstd/1/full.distro",
+        "hash": "sha256-8fPcTojFY+iCeW0djGbIoYbv+vuAwST1gBKX/IUlMfQ=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1043/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "1.0.1035"
+    "version": "1.0.1043"
   },
   "osx-ptb": {
     "distro": {
-      "hash": "sha256-JcNrICgKDo53C3lp1LpgATF2rmv1jfSgWv4kPXiYgjA=",
-      "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/full.distro"
+      "hash": "sha256-vBHe9wN9E7gqMxH30irStQ6lTw3ilKkpPBrEmuJYdtk=",
+      "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.274/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_cloudsync": {
-        "hash": "sha256-F/RQMW8zm0DtQa5Ypqw1QsbExL/JuBmTmVEGddUpLUg=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_cloudsync/1/full.distro",
+        "hash": "sha256-c0dmxCutapJL7RQJaS4eO7iUXsEpPVHNoN1EM2tFBf4=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.274/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-7y12YdLYQA0+xquZdja+bfKX15TiqvmB9vlU+sunKj4=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_desktop_core/1/full.distro",
+        "hash": "sha256-jBq60ssBrNuO9bMBioM00ucoaQQDaHQte96XgHKexoQ=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.274/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-6knjyvmUEROKoCzIXFOSCQBywJtXzbFGi5QqaTXraL8=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_dispatch/1/full.distro",
+        "hash": "sha256-Jy7J/7a6m+yY3LQ8kZVwYVeFVH7anXQo3wRMo6II91A=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.274/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-MM/pmX9tb+Q3Wb2F28WEtySbvOIk502wJAhvu1aa0Hs=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_erlpack/1/full.distro",
+        "hash": "sha256-k8FeDjDvzdNYq+5DS8vhbCLWVVupzw1S4Bq8vfGplXI=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.274/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-x1Fqzdig/OifmHukKH9DLoJFij2dEPUuWjpjo/9smgw=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_game_utils/1/full.distro",
+        "hash": "sha256-CMQqKNRzKbJPTf/H+JG32xxF9ijSunwD7/XqbeClG7g=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.274/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_intents": {
-        "hash": "sha256-oyDImguvTM50KHi07R1JtJB0lfT6XNSj+YAOFTNNLgc=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_intents/1/full.distro",
+        "hash": "sha256-XW8r1bXZf2U/AcumFelUZuqmMBa+msjKMup7uF1Ai54=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.274/discord_intents/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-iuf7U7X8tSt0a0NyxU0shkESJTx8SxQJPnfOzJvIhXQ=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_krisp/1/full.distro",
+        "hash": "sha256-d/3lvQVcNaVIhs8QWEOkdNhgXQVoXnNXYVx11fmeZJc=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.274/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-HxH5H9Ocq3b1BqrmMyng+LyW7xOMPljZaqyyBcdDYCg=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_modules/1/full.distro",
+        "hash": "sha256-nPBxImFwHmAO1Pap73S3TMgdS2yYEDEds5RW5PG6HdY=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.274/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_ndi": {
-        "hash": "sha256-nkP2+XBoNwrf0HYTLqKzI/CfcSUphenPzScum1/7KIg=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_ndi/1/full.distro",
+        "hash": "sha256-0mGN76nZ4AO31uVdKN1L0cEgbn+V+QKfcnxTYHXBuSA=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.274/discord_ndi/1/full.distro",
         "version": 1
       },
       "discord_notifications": {
-        "hash": "sha256-YE9/lBoAJmTq50KkqQn6TCKwfozjwUM0K2DndwRqm1o=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_notifications/1/full.distro",
+        "hash": "sha256-+qGtsUIVEYELor/BYl6e17jpU3GdjUB3sMN8sBZIRbc=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.274/discord_notifications/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-j322UYKhsgAYkCLb4pRrIxRhP6jjYljvcz+CMNaHTUk=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_rpc/1/full.distro",
+        "hash": "sha256-j+JBjpI4Unj2lbbrsWFQEWG0xfpeXV9zLMOUgOoUkBk=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.274/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-ZZ/CjyvMxcVQkqE9go1ixWK77xyyhXWSNr9+WF3yaKM=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_spellcheck/1/full.distro",
+        "hash": "sha256-df2aBLWC8W2CteGY+3CWdlNToXQd4ZOjFyZWKiFBDZk=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.274/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_sysimg": {
-        "hash": "sha256-CY2gDg6O4MBA11TPVF7k67cfR8d6Aiy9MNGSEBEzzqA=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_sysimg/1/full.distro",
+        "hash": "sha256-qi/19fbM2jJje/tiVc5B33X05NUGZxgvNeo8Sm2tn8s=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.274/discord_sysimg/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-/eNtI+vj44xXTu9yU7dfjJF6WtPZ0JcQoggrGr7Fe/Y=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_utils/1/full.distro",
+        "hash": "sha256-tbz2bgnQbhFaj4VmHdo/Ef+/u5mZPXLdf5X5Ns3IIHE=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.274/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-60nzoFV/To5gXv4MgprycB4mkhtDe73umJbRFhv7cw0=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_voice/1/full.distro",
+        "hash": "sha256-75SkzwGcGgoEIGHE5XTVPpLhB6FM5Ob1t9M+W9q8azk=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.274/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_webauthn": {
-        "hash": "sha256-oQKOKVrhOwskrPsRiszUlUmAwFJYi9JW3P87Xka+bjY=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_webauthn/1/full.distro",
+        "hash": "sha256-2IQ9TyOGeHZpwvc2ckGOdkYnsy9uDMKcKB7AOg4qsF0=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.274/discord_webauthn/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
-        "hash": "sha256-ccRvO9yLPoZ13kdXwAVSYpziU43ySKTHLMWtgn9vt8E=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.270/discord_zstd/1/full.distro",
+        "hash": "sha256-4g6YbkYqJ3irXAs9o0CaCPqZXX+Aqow9yyOEPOX6uVI=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.274/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "0.0.270"
+    "version": "0.0.274"
   },
   "osx-stable": {
     "distro": {
-      "hash": "sha256-hGOglQUtcqpj+kRliPbVuIFbYr33rZTWSgpMpWew/T8=",
-      "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/full.distro"
+      "hash": "sha256-N0QPRt+/jd3d63D46nDAQV3VyymdbznqeKuzz55ulCs=",
+      "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.424/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_cloudsync": {
-        "hash": "sha256-ZEHSH/+8dVJu7hCmJ8ctpnCSiEqSQzuNZwpoNA9oLrc=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_cloudsync/1/full.distro",
+        "hash": "sha256-9/+TZTzMJJxxkMcxKll8Dgqu8iR7Rb6HN3j8Pyac/to=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.424/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-VJ3P48d8wBdDxbKAcEjKQ7sHFIAF/QBnj1JKdET5y+Y=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_desktop_core/1/full.distro",
+        "hash": "sha256-Sc7TKBhrNTjY8tdLy0vMMzf9Xj6Fv9Z26dMVzmvNS/U=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.424/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-jpajc8hM5qtt6C1rclL0U95W9zrW3qz8iBc70WumDNQ=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_dispatch/1/full.distro",
+        "hash": "sha256-h66PXPBFnmsaHUGhuIhvRMf6ijDbncv8nJ8k0v/hCvA=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.424/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-0/Je3B8ZiM0wAFnbYiDGAj0y6YBFlyUYTQAEbHe5WpQ=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_erlpack/1/full.distro",
+        "hash": "sha256-3XbVq18S78d9qE6tyM+cle9HlcaMZGNW/N6a5d1x3vo=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.424/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-XhVFI6eYM2k3h6c8A4ewYtHNe9aK2+OqHnkKHtmiF9E=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_game_utils/1/full.distro",
+        "hash": "sha256-KSU/NvZxC25Obg2kvNBtaW1Rx3ZeDMaNU2Cb4loSaLs=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.424/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_intents": {
-        "hash": "sha256-BAmW6olOs4KNkza83LuRQD86+4+PVndMXdNNeuyjVX8=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_intents/1/full.distro",
+        "hash": "sha256-1fnD8jlbMlomwCT90AhJ43xxsTNbPsauaSa574r++o4=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.424/discord_intents/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-9qxjbA+dmEF5uc339dTHICMEWPVvNSKHIYpHEqpFVdQ=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_krisp/1/full.distro",
+        "hash": "sha256-zHEvsC9zBysLvdEFmcDNhbWmFt28pEqTPrSU+xAhCEc=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.424/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-B4Y8o+FX7TG+HTwYZlfcxtQZvy5Wgayp8Afc/qddDjA=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_modules/1/full.distro",
+        "hash": "sha256-zDnjAfGxUtw1RQOoehjyFMue5vo4ua6CPfvJgeJw1yw=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.424/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_ndi": {
-        "hash": "sha256-8WZQcUEtq90ZHeaWM+E3gR4O8hb4OunlJLoVO2wSdOk=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_ndi/1/full.distro",
+        "hash": "sha256-OB4Xthf+K21smeZhuL4ryyTdJD1RFBQVBaFQfUoiKY8=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.424/discord_ndi/1/full.distro",
         "version": 1
       },
       "discord_notifications": {
-        "hash": "sha256-QnzFZ6hsNAC/cxGb9j+kvEQyXzGLw847tnS5mBk64bg=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_notifications/1/full.distro",
+        "hash": "sha256-uEdbQif0B5JOUBEPkMJrBB5tMhyAM5620PFKBsE2Lcs=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.424/discord_notifications/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-j322UYKhsgAYkCLb4pRrIxRhP6jjYljvcz+CMNaHTUk=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_rpc/1/full.distro",
+        "hash": "sha256-j+JBjpI4Unj2lbbrsWFQEWG0xfpeXV9zLMOUgOoUkBk=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.424/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-v4r4AYXJk+fiwLTZQNEpoAZjCmQtxGSzBqEoeg4yGBQ=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_spellcheck/1/full.distro",
+        "hash": "sha256-GByBpor7HR/hEeQhwwvSK/4pX7SyDjbq646hGaEPWpM=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.424/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_sysimg": {
-        "hash": "sha256-nGJ5+rQuO0EgSViy1kBC41KSn260qLF3shY2oXntyP8=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_sysimg/1/full.distro",
+        "hash": "sha256-UNa8cvFuNDgMS2nYHcLTUNQUUQey4ocU8f1OBW07Uwg=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.424/discord_sysimg/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-JzkbLjnecdgeHng2qzWNYNJnjZCKfrQVvbXROu4Zrq8=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_utils/1/full.distro",
+        "hash": "sha256-j8wuWq3Ps1N4mGo5sGzGqVFX6OlyJWTXMkjqX33n83o=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.424/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-H9BWm+5hKCH4bvCyOJyMpak8Uje3lpDc3JqnLNXNUkA=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_voice/1/full.distro",
+        "hash": "sha256-daiWK9paBQK+LjiSFSvMSFqIv9BOzlwVR0gn4hkzlWU=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.424/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_webauthn": {
-        "hash": "sha256-idG3VygxSMx0aZTX8AiYnuXCeybbzk+5Aqs7rmoF3M0=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_webauthn/1/full.distro",
+        "hash": "sha256-0aZhsJMjBHSSQTDfiEaxDa5PZqpO8ZYGZW8PnDSUxHA=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.424/discord_webauthn/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
-        "hash": "sha256-hJssctJCL3OXAPNwp9cozIG7kUkG7HQ/qGjv5BW6T0Y=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.421/discord_zstd/1/full.distro",
+        "hash": "sha256-LCPIkrXYXZPW82Fu8NDbSBKimqtEF0Vx7NDU1DsmfNc=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.424/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "0.0.421"
+    "version": "0.0.424"
   }
 }
