From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] discord: various update
Date: Wed, 02 Sep 2026 19:37:48 +0000
Message-ID: <559257.patch.bf4539ea053d@nixpkgs.nixlore.dev>
In-Reply-To: <559257@nixpkgs.nixlore.dev>
References: <559257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559257/commits/bf4539ea053d8e77dc9632874055d7b4fec9a4f7
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 232594377388c8653560d53a61583c8f3ef7bd76)
---
 .../instant-messengers/discord/sources.json   | 404 +++++++++---------
 1 file changed, 202 insertions(+), 202 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/sources.json b/pkgs/applications/networking/instant-messengers/discord/sources.json
index 1d6c3a2848d9..d407482447da 100644
--- a/pkgs/applications/networking/instant-messengers/discord/sources.json
+++ b/pkgs/applications/networking/instant-messengers/discord/sources.json
@@ -1,78 +1,78 @@
 {
   "linux-canary": {
     "distro": {
-      "hash": "sha256-BNQNOzFsyHIlLiK7A6LAu19TkcAiDDx89Fk7OsUales=",
-      "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1576/full.distro"
+      "hash": "sha256-fKTr5/vkjP7sCc1yrS0kOVmi2OrqIVb2JL2RPUsqQnw=",
+      "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1627/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_arborium": {
-        "hash": "sha256-kT/0a5v4uAmFWWulmDWeGRv6oN5lc9n/HJwWsr9l2NM=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1576/discord_arborium/1/full.distro",
+        "hash": "sha256-8phc8K4TUv4mt2ntoYlaBRg4RtFuVcrfirY64Qp+ZBk=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1627/discord_arborium/1/full.distro",
         "version": 1
       },
       "discord_cloudsync": {
-        "hash": "sha256-wyJvwriVCmae8JFWFXYJ9soCPpseUPHGYEOKHW02Nus=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1576/discord_cloudsync/1/full.distro",
+        "hash": "sha256-jFtuRcUn+fKYUN2wkiptosbKl/7e1CVmeVUtHyJ8MY8=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1627/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-JQUFPdtj7aBkKr5R9+z6oL7oVV0NJbVGNETp+EO6wNs=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1576/discord_desktop_core/1/full.distro",
+        "hash": "sha256-2dUsisCRQjwtD/d1q0PiN3XK8cDNnzvxznOTJNcTGKY=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1627/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-EKaAD3agTQJ1KaNdOf4jBvGWoJfDTWgTs+8G99nycls=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1576/discord_dispatch/1/full.distro",
+        "hash": "sha256-JceufgMU2nH2aogafb5Is7gLd0h9ni78kTbuYOlJaHQ=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1627/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-IPdxHTzaXv/r0LwVAT3quztXaK8vOCNJh1v55xmEcEw=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1576/discord_erlpack/1/full.distro",
+        "hash": "sha256-3mLWumzibVOYtYS1rbn4erJeulxy5ZtfCRLQaAqeAps=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1627/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-mBunzae+Z4nR1tjMTRWTSVpyOf3pMxUDlnw85upZUwU=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1576/discord_game_utils/1/full.distro",
+        "hash": "sha256-g4pNJtLQXSnKeFZsZFERZo/3miCWAQVVQlP7rpb7t3s=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1627/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-yTvD3BzhH78hb6D6nWLRqu+3VleABNl+BPZCwMOM/vQ=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1576/discord_krisp/1/full.distro",
+        "hash": "sha256-NLgteYsBOypnUODnWpXqc/qR4XDKDo82MCzohhcggxA=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1627/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-Y4llPF2dyYFswmwrJXspHxp9pQxtqTW+4GZ8Op8KCHo=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1576/discord_modules/1/full.distro",
+        "hash": "sha256-BQrgr95SnpYlD1d35UbNo1OAOB5sbfyHK+AUVSgOplg=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1627/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-RmUSfrf8HRW5p/Pl7F4ruGLRGgS60z+aWR7JHqmSeDI=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1576/discord_rpc/1/full.distro",
+        "hash": "sha256-bEPGrW2uzYm3hgTRuEsGZvdo3mnT2Qg2rp8sHV1aRNc=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1627/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-s+kgdS4JfvZq5+HrXzoZ765+m5c6s0QjFK8ogFNw5mI=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1576/discord_spellcheck/1/full.distro",
+        "hash": "sha256-L3XrGaU5dHyNTjRvzFsLpgnARNZyxPrtJnHgnwtphR0=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1627/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-6bPR3g63x/lbrkVT7MUAxA6uvNU90poRkrzVlRNcRa4=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1576/discord_utils/1/full.distro",
+        "hash": "sha256-DxcXM3/jx6yu6KQTTSxvkNs0EI/9Dn7iebvjAo66r5M=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1627/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-532zqSYG4GGIK+94HfnbvrOr2Gh4lGEAo0jOZdVpgTY=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1576/discord_voice/1/full.distro",
+        "hash": "sha256-z7WvZ6A33ohjpxfw4v+gK36juG1aDppAvV0piBSWheE=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1627/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
-        "hash": "sha256-e7R2k88OIUpdOghohak+QHEiFhzoxD3y7TCkaO8zf8c=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1576/discord_zstd/1/full.distro",
+        "hash": "sha256-KFVV6YOezaxUMXpIfefTVndwgrPNlFwuIV2XPu5PDL0=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1627/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "1.0.1576"
+    "version": "1.0.1627"
   },
   "linux-development": {
     "distro": {
@@ -151,78 +151,78 @@
   },
   "linux-ptb": {
     "distro": {
-      "hash": "sha256-rvVY35FvDyW1cGCn3UoTubeMPppsvqMoqWyb6SKVzvk=",
-      "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.206/full.distro"
+      "hash": "sha256-Q9bks5auAvdLgra4XjdfPWuTB3vk9XLK88qDzt/n+u4=",
+      "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.207/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_arborium": {
-        "hash": "sha256-I8ShHnk09JgaN8JbNJ4ypqIUUpjaNvcbkHwZOPEmlME=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.206/discord_arborium/1/full.distro",
+        "hash": "sha256-jMExmUWqVbOq4EYIoyTNGKS/rfkU4+O7Z+Fg134B5kA=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.207/discord_arborium/1/full.distro",
         "version": 1
       },
       "discord_cloudsync": {
-        "hash": "sha256-2L63AQE65sDijjWMfUcg2TYNOd1RmL/UEGw4tVeMacE=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.206/discord_cloudsync/1/full.distro",
+        "hash": "sha256-B01L+R+aqv1RE3fwzHpN4F66QAtW2aPtCe4kwxndSgc=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.207/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-5cZniGW1YERHZba2sWXk3KsmqqHs7/gRAcXqvIraIak=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.206/discord_desktop_core/1/full.distro",
+        "hash": "sha256-bQs4Mw9m6EgEvxJQhyVDDZxmEIl1+QF2fEGomFWBfks=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.207/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-5IuFLhPbHM4y0GeRzTQv7EeHu/3IKSWaC6OZceU4C0w=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.206/discord_dispatch/1/full.distro",
+        "hash": "sha256-ZVeNgOm+LJkfPWUcmuU2WpUVXv97rQhddra+4vddfbc=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.207/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-gg9apvFeb3yaDaGI7LxsEsVG4aJEoutbX8Mirf7iKvw=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.206/discord_erlpack/1/full.distro",
+        "hash": "sha256-dHKetV4PhR3MJg15n/C4d+g6g8q+WQozh6eg1LEb0Ps=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.207/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-WJhVpqix0UL/H6h4XKLDnTyNO8D+169HZJF7nfyQO/s=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.206/discord_game_utils/1/full.distro",
+        "hash": "sha256-z2iSEoCSAbWaU2Ne9/jZUfv9JCk1sYremsP2gruBQbc=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.207/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-EFXpq83j/BMjUz7drDGINdCUD9AcY3xMxCVIagznUvg=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.206/discord_krisp/1/full.distro",
+        "hash": "sha256-xQeO7W2XlWw+dc7NJY3ne9aNQL0qzZU200mSUhiTYiU=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.207/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-AXHAyQMcTb6uabLHV8Lk19x03ua8DhJgjFV465pVlj4=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.206/discord_modules/1/full.distro",
+        "hash": "sha256-0FcNSnp0ycvJ8DNEFOB5p+YZmd9uZHZiRHhqJZVwtZ0=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.207/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-RxEYoZ6kvdr57VlUdBp7BRDs6M4cD+6WH1Oy1gHPbi8=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.206/discord_rpc/1/full.distro",
+        "hash": "sha256-gNzN1OgThJdMEZLos56V/2ZSGrLZ3jqmJw8DCnxLKwg=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.207/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-ODCIIRCNM7cPMFodKe2zSRIAlgRRcJm7fdNFFWVMliM=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.206/discord_spellcheck/1/full.distro",
+        "hash": "sha256-KkY5vaELo/9FdTJDygYM2+n2e7xxEhBdmwHf7GiD2hg=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.207/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-/rJuuQMnS1mOMzBOi8RASdzdeRiaGcOUdfO4PMOQ5SE=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.206/discord_utils/1/full.distro",
+        "hash": "sha256-bxWkpq0mY8a3Um2HoTDF+1xuY/0YNS/UHGc1xb6aB+E=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.207/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-Ue1qfeS5gJ0wP50JM74+XvOG/TB+CZVvflpv3HgdqK4=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.206/discord_voice/1/full.distro",
+        "hash": "sha256-0k2Y/qhKv551VDkIwenvZ1Gj01pEL/IRkF00d7t2vEc=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.207/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
-        "hash": "sha256-GLYnIN10RBec54Xw/B9B3Col7f0IyFZRnXcf+bt+vJg=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.206/discord_zstd/1/full.distro",
+        "hash": "sha256-xSmXAHdAQpbgdOmHLorQU9ONRvKL62+s4+OaX9ZyKsk=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/linux/x64/1.0.207/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "1.0.206"
+    "version": "1.0.207"
   },
   "linux-stable": {
     "distro": {
@@ -242,9 +242,9 @@
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-IKEkagNscLksT9TMsNjZFrhcgXr0jVMXlT4g25cx8Us=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.152/discord_desktop_core/1/full.distro",
-        "version": 1
+        "hash": "sha256-YNJiO7xyeAMEYioARzVTTYcnBQtqqeQLi/y6eOpZ7oc=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/linux/x64/1.0.152/discord_desktop_core/2/full.distro",
+        "version": 2
       },
       "discord_dispatch": {
         "hash": "sha256-A+1g70FYSe+CY9/a/S7BSIGy5OMfFbOrbnoJTPVAUyU=",
@@ -301,362 +301,362 @@
   },
   "osx-canary": {
     "distro": {
-      "hash": "sha256-9co1+qZefrLv1K4lnU5Xwgj9/eBqNpzRmYW5vLdkPDM=",
-      "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1235/full.distro"
+      "hash": "sha256-UP/fCbqWT/dvpcWNYR/5n/XuqmVpAhCxjYaHWvk2Cjg=",
+      "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_arborium": {
-        "hash": "sha256-V0cQcMLSMw45vK9GGcqaww+WDjH8HoY29GlokVcEAV0=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1235/discord_arborium/1/full.distro",
+        "hash": "sha256-3VO8JC7ebIzMziyhH6brav7p8TtPbl4sq61pPbJOMzc=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_arborium/1/full.distro",
         "version": 1
       },
       "discord_cloudsync": {
-        "hash": "sha256-6dI0ON8pQ+Gh+L77y9VnXThjs7PJe9nv2NTBR4Otfhk=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1235/discord_cloudsync/1/full.distro",
+        "hash": "sha256-kLSGxgA7S3v+xeZBtGgN0khkxdh9hcbrsGlyVBjw1cE=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-1Cd/HnwlOBk31L0x3YrToabxe/Vyw0VaYPVgNuQG+/c=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1235/discord_desktop_core/1/full.distro",
+        "hash": "sha256-Nhi6krB47b1VDk0CgAnwA+PvstX6gLcLbZImqf0c9HU=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-dmYG5I7a4EQD7U8Jojt2EDAUmEE7p2VOnijTO/TdF20=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1235/discord_dispatch/1/full.distro",
+        "hash": "sha256-cH4vazbRvhzI9YqlTgCDRAxIkw4qVX4cOV5dtlxMeuY=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-yBKtw+j16NHpSTcYS9n4iKQgeVNIwAfSsB3C9DIbEoc=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1235/discord_erlpack/1/full.distro",
+        "hash": "sha256-x2DM3JHnpQ2+Wt4rceU5Z0mtxzUuXH/oE4z1ca3QAGY=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-m4DFxqv2x36qMCTeJp5B9XyyTupwjETrhSK0sV+GLec=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1235/discord_game_utils/1/full.distro",
+        "hash": "sha256-kih79540futkJFSWoTejizyJxB/Mf3K3nxATdXm2x6s=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_intents": {
-        "hash": "sha256-8YvFEAr+OYjfLRQLRF7VVbGfKVIbW4bov1GXz9xobdU=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1235/discord_intents/1/full.distro",
+        "hash": "sha256-vr7+4hRAyxys6CT5o/x0fIwdjETu09d/RCtSVlz2mEU=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_intents/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-HUvA/45D51g7mu63I8FESqISOfJjkyIb3eCsllej5vY=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1235/discord_krisp/1/full.distro",
+        "hash": "sha256-Dspe24q4z9/bBSoc6N7Z5w8GPFNIkkjYMAroRupehqI=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-qMuNrAFufG7ujORzTW9W9dkQRcKPUT8w9lmBv2uzZsM=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1235/discord_modules/1/full.distro",
+        "hash": "sha256-eYq4mX8RREjp/xR14Rv8U+bJaabaE9rq+vDRQvzQqH0=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_notifications": {
-        "hash": "sha256-GCmofjj/hXrorH4zDykUHqHjDbn87AQ4Ypqhg049RkQ=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1235/discord_notifications/1/full.distro",
+        "hash": "sha256-J9EfoyGE2Ft1SSWrOGVfyJ/Ib/bc1uiyt9cD69tXUQM=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_notifications/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-mGDreWl+hE759OYdih/mYhULBjZFBhgTWtGVtOEmKtA=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1235/discord_rpc/1/full.distro",
+        "hash": "sha256-gk89NCtK0LLqRANigvkdjEHTjpRvnKm6fc0+pt54IEo=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-+g/URoRFl5yRgKNg76FNQVM3io4+v/HksgJfV8iE+hU=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1235/discord_spellcheck/1/full.distro",
+        "hash": "sha256-hDDSdkjDgz08vZ6BN1jZVh31bJsRGHsenYCWXyd3WK8=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-eMjSyTPurOk8bADY3sicvREpy9Tdo3zaCcApTV00oco=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1235/discord_utils/1/full.distro",
+        "hash": "sha256-vTPvAY0RQP3vJTp8QhyYY03ZVEgumIhSIP4ngTPlvKs=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-0EIaoHdFEnjGK5GArgOiCtvwycGJ2wrhykbN/xqzunI=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1235/discord_voice/1/full.distro",
+        "hash": "sha256-Xc7M38bbRC1ZlxMk0XkCdW0edyWVcfzOrsd7YLb39MY=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_webauthn": {
-        "hash": "sha256-A5eJ60MQL/lhadgHdgw9alOlkFbN6mmol+uGSbpJDLw=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1235/discord_webauthn/1/full.distro",
+        "hash": "sha256-XQhYnvKtsmiDKxT7V3yUOx360kUXYLfdEBgMAz02xN4=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_webauthn/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
-        "hash": "sha256-0Y8yKLJ+cSm2TnDF5TiosH2pt68q7UkI5BEtmgd1M3k=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1235/discord_zstd/1/full.distro",
+        "hash": "sha256-MgkmX1D2KMeCHz1owh0b2ZUWPfWrEmlbiqYr9a1VDp0=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "0.0.1235"
+    "version": "0.0.1256"
   },
   "osx-development": {
     "distro": {
-      "hash": "sha256-AxJdjMhqczCvcyP36DZA1V77De54VLXJMDFuIx/4Kno=",
-      "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1012/full.distro"
+      "hash": "sha256-ZijJyatJvrcSWu5Iq4tYIv+i1D7Hgqz3kH+o4BYbhUo=",
+      "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_arborium": {
-        "hash": "sha256-1rooxrHTw2zz8zhrOsjXOVcaPoD41XqXgeAKo6WADfU=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1012/discord_arborium/1/full.distro",
+        "hash": "sha256-XtUrMBmI+g9fbzsDsSSfwFL1piRxWIONHaPiZTQmpmo=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_arborium/1/full.distro",
         "version": 1
       },
       "discord_cloudsync": {
-        "hash": "sha256-eoQMlpNaiOFk7hso03BUWlihSWLkT2zM+eRXPp+xrEA=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1012/discord_cloudsync/1/full.distro",
+        "hash": "sha256-3L48hdOQ+Lq5rnNBzBy/HGqmmx4Wyt50YdJGxfx3h7s=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-3jAQsVaIroFL6Wfqnlu6iwbek0k/1Z+IuAKXs0KNHho=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1012/discord_desktop_core/1/full.distro",
+        "hash": "sha256-aMMoX5ODlBb1bAAp+3A9OLLxIo1kmTsPF+47zs//Gu4=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-V6mqIyF45hWht0MFgjyVBBbmiAdvPgfHJYvl0LWmDUk=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1012/discord_dispatch/1/full.distro",
+        "hash": "sha256-gJ/KtS9qjy+FmVHxpNR6XkmcwA2nOjmBWHU3sUCehLw=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-OJvn2Diy/fqgUve2L8lak3WsL1DUteLpWxbM8nA+8jo=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1012/discord_erlpack/1/full.distro",
+        "hash": "sha256-+0ExSIVvMQWGboVYYng0Ncr+MjrmOF/7xZ7a1KvIsZg=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-WutxVu+zGIDFGbELFyjb5dBVrFJRJj5V8JTCmn4iMTw=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1012/discord_game_utils/1/full.distro",
+        "hash": "sha256-RcVLZYzA+jS7n8xXS+f+pkQ+f2w3hi0qIZh2zPUQCuc=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_intents": {
-        "hash": "sha256-IIJU1Ah4b3gxo6CrFue/YOWy2BVtUvbfNO4w7ERCAQM=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1012/discord_intents/1/full.distro",
+        "hash": "sha256-1MUzJopQ/BED9UMur65DJWFCkgrw3Xlu4Y3ItBX/TW0=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_intents/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-Ob+b2d5LFXfJZ6mFRfH5lLaVDrPwr9pnNnBHtZ/0dyQ=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1012/discord_krisp/1/full.distro",
+        "hash": "sha256-utIdxi9tyR7cvYDBACWunNABKk0vtr/cjI5jIYvquLc=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-QB93JvGxNxfqO9vfeREsTugvYtg1frlDn5yAmwERISE=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1012/discord_modules/1/full.distro",
+        "hash": "sha256-EMQ9e+gFZIOnG1SS9Q+h0lB1yo+ByULyT/H5twNOU/w=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_notifications": {
-        "hash": "sha256-TxctbxtERNH/Yl0FzHeU24pHn7A1MfMn+4hXIbApD5o=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1012/discord_notifications/1/full.distro",
+        "hash": "sha256-ai+CIMOiPFswrVSB3J46VXgDpuRHPQqFDAYL4RnrWzo=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_notifications/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-AhXfGIn8yJM88SpQWRwoI3YXm7tpPbOc6GpxHA+HTmM=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1012/discord_rpc/1/full.distro",
+        "hash": "sha256-rVokXOQnMUb75i3nenmHHdbM1UuXjFe+F3J8DU/2/dg=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-x/054CiPQDI6sUdo2igu50ewg4S5KuFLoqm1sWW1wFc=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1012/discord_spellcheck/1/full.distro",
+        "hash": "sha256-TYUVId8Y4kcNLIde54M8N4zFntdY9QhRKXZQ3JcxfMY=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-GtIoZPTK/PfZt/UeRafoHEjS4Y7XatJKyyqfO0YvD6c=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1012/discord_utils/1/full.distro",
+        "hash": "sha256-mQ786DyCLgT8yNR/roX3mSrfa0k+Oze7/zNsp2CZCIU=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-TiXEGpRhqvql7UBMkhQ+3F8Ulm6mLMVSSfeRTwTxA18=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1012/discord_voice/1/full.distro",
+        "hash": "sha256-6DxoYnWBGUUSX4Qrfa8WaSjo8UNHm2/W6I3dC7P7XjY=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_webauthn": {
-        "hash": "sha256-bR4rs6P8jigB0oVUmaYkMTTxcN8pvrS/U2xribQMob8=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1012/discord_webauthn/1/full.distro",
+        "hash": "sha256-U79yaA+TZfTXtjBfYe++OpDJbdB83J58FXLnPA3ACU0=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_webauthn/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
-        "hash": "sha256-HDKanat3AvBc2V+sikNiFzgPzVuZax7heQaJN43VBF0=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1012/discord_zstd/1/full.distro",
+        "hash": "sha256-KHKEBdo5E6p8CzIGBDBYXbT1eDIkjWy1IyZKRlLA9lk=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "1.0.1012"
+    "version": "1.0.1013"
   },
   "osx-ptb": {
     "distro": {
-      "hash": "sha256-5iQy5SLHeITTlY03gJUNUx1PKC1jOQbdIo2zUVyDGuA=",
-      "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.251/full.distro"
+      "hash": "sha256-xqK2ccjvIq2205uSde7nZwuzjE7U3V65xbISl1O9Z+Y=",
+      "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.252/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_arborium": {
-        "hash": "sha256-PyaPQwTY/2Cpv5DtDOZJ+RFKAYAyzlT9v3AFF36BKLQ=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.251/discord_arborium/1/full.distro",
+        "hash": "sha256-392qPOUB5/+KYju+svk+Vphg+ECmDdwE82NAWD5Eubw=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.252/discord_arborium/1/full.distro",
         "version": 1
       },
       "discord_cloudsync": {
-        "hash": "sha256-BbX5pZd++LNV+3JQFwH8kJ1bh9RWE2Yqq2eCN5+0/H4=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.251/discord_cloudsync/1/full.distro",
+        "hash": "sha256-dB9v3tSGOGLgQ0fF+q0m8ckZpBqsC/NXoKcgZStjmQs=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.252/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-nyfIF5erFieTIiCsQL6GNYxCO7Gpz8DeelO/B2Rpw/E=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.251/discord_desktop_core/1/full.distro",
+        "hash": "sha256-kPusXzr83hV2JDCHY7dldgmD0rWMIjfwPTznizQb++w=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.252/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-4mJogxLOZnEeZ5MuI7p3tSbe7vsxb0eGmpzT6MttT2k=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.251/discord_dispatch/1/full.distro",
+        "hash": "sha256-LCfwTLjH+W58GZPhlIvpsafywd6hm9e4Zc/JJEE7lH4=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.252/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-cLJk6Szerl1zTZ0v+Zf9UJP+OXO+nCEC2bdbZACvnPE=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.251/discord_erlpack/1/full.distro",
+        "hash": "sha256-2L/D74gNqiycvKxoaCYJGeeyjf45qTeQ/eFa7N6w6vE=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.252/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-oqNKT3eoLPsNJqlfm2AzEklOiGfc2JscAEsXL5Wamyk=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.251/discord_game_utils/1/full.distro",
+        "hash": "sha256-wViTZ6iAtKtR2ny5uSj+3/vxn0z4mPhKVCDTEPQufmU=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.252/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_intents": {
-        "hash": "sha256-CVlq/aYaAkPDxZWrrxF6Bs2iIHE5Pn6inQDlgmTrJ/E=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.251/discord_intents/1/full.distro",
+        "hash": "sha256-m11Mg6dE5R+Om5jkk3spTK4QC9fapaklioIM4puAa0g=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.252/discord_intents/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-bVATOPBQT95sjIdjDmTV7UtzsbbUJPt7wJzuB42Pxm4=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.251/discord_krisp/1/full.distro",
+        "hash": "sha256-xFGTfwJ/50pBAgShh2aglGb2VoROHR1aElUVFuVVkzE=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.252/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-55kX72P0TNG2Fjd2nC8VBdkzIDiwe43k0npi14OhHvY=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.251/discord_modules/1/full.distro",
+        "hash": "sha256-plKi3K4GuAEgWdyzYXQMlSZbhdMcmbBFoAe1tl8jJd0=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.252/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_notifications": {
-        "hash": "sha256-ud8Gdem7I0wWztgXLb5nAIZKbjRJFe7vC4rDuWcVtVc=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.251/discord_notifications/1/full.distro",
+        "hash": "sha256-tgwZxO9PvUrdIfqtweOgqx81beNIqDW6EUvrfOVByT8=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.252/discord_notifications/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-udobFEZilri4O5flLuYB/6xeUu3bRAmHzl1tYg6jhqc=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.251/discord_rpc/1/full.distro",
+        "hash": "sha256-flPvXkXnvmIGWm+fNl1vz3sqNAOVX/2Jg8p0Ux1qwFY=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.252/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-qm0rDkgQ9cCvg/iRWPGeJ88JEcboRh2hIRGZvuF4Bps=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.251/discord_spellcheck/1/full.distro",
+        "hash": "sha256-mv+fYsdqFfWaIWewqpSfgDY0g+HMGWzjT0Z1a7xz+vw=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.252/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-1VbHOcY9YvN1fr/jVSLT4uzkfqCH3jFaeG7VAP9Egb4=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.251/discord_utils/1/full.distro",
+        "hash": "sha256-vJ9f3liVgZEa38lBUK+uEg6H0vfDLWTsELAwUAn769c=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.252/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-g6NZ8wftX0NQo1RPgVIRttkMWneYLHQoCPMXABHryaA=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.251/discord_voice/1/full.distro",
+        "hash": "sha256-GtyeRTOi8OQQalHYiL/ec0G3tg6hefnxJlfAokQ/A2c=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.252/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_webauthn": {
-        "hash": "sha256-v3b3G5zNsrxN0YbiWj9CnpJ7pElD/yEQ0FuhLHbBTV0=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.251/discord_webauthn/1/full.distro",
+        "hash": "sha256-GpyqMtJqmVRIMmPdnBWRmWXLcEjCQPu3EShRaZ5PuBI=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.252/discord_webauthn/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
-        "hash": "sha256-QSIsCxlGm1zoWVsgocJzRm40p6q8va98itL2r+Pteyk=",
-        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.251/discord_zstd/1/full.distro",
+        "hash": "sha256-L8fVldjKOA95/gd0vJRAn3p2oRHwQi7iv9DfC5RwpEM=",
+        "url": "https://ptb.dl2.discordapp.net/distro/app/ptb/osx/universal/0.0.252/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "0.0.251"
+    "version": "0.0.252"
   },
   "osx-stable": {
     "distro": {
-      "hash": "sha256-3rm5PmBdDnyzea20P+BjEGtLRqlVEoP41Xt+K7ToZr4=",
-      "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.405/full.distro"
+      "hash": "sha256-Xs01Ui0u96n2Fpc/T5qObZWjqmbNuU4WTa9Z8OOtNk0=",
+      "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.406/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_arborium": {
-        "hash": "sha256-QqwrF2RnvD0/qIg4w8AVVCNpWHCJfORLpmORb5bS48g=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.405/discord_arborium/1/full.distro",
+        "hash": "sha256-15EkIwQbVXPCnv65FpUc05Y+W/LfiIcFD8BJ0DehqEg=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.406/discord_arborium/1/full.distro",
         "version": 1
       },
       "discord_cloudsync": {
-        "hash": "sha256-No7N8S1iybTalWHjsdu2Q3brsftAEFspW25jX1FDurA=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.405/discord_cloudsync/1/full.distro",
+        "hash": "sha256-z8yUwMAWanKhcs1dEIB2Xn05KPjPqDInE56pbbHis+c=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.406/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-HEes8D0s/M6rawNH2roB8lqYn4ApZz3kApphY1ezuis=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.405/discord_desktop_core/1/full.distro",
-        "version": 1
+        "hash": "sha256-jtzoHhXgMlPRkyd6FO52IyMyTjVzonJslADK1G4toiU=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.406/discord_desktop_core/2/full.distro",
+        "version": 2
       },
       "discord_dispatch": {
-        "hash": "sha256-hKcC+xAJEpwS+M1Ib9Pddd8LJlTNWb/oaIs3DkUnKWY=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.405/discord_dispatch/1/full.distro",
+        "hash": "sha256-FteG3F0mMpOiLburBCySJ/DacqT01T2jfx4m5UW1UF8=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.406/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-XIRdZYiKWjLJUf21KesnHJSYpdNl0QlsCDp52IMz4ro=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.405/discord_erlpack/1/full.distro",
+        "hash": "sha256-p83ovML/oSDeEsdjuP9RH27ehXzbLLjVwAS1a58ItZ8=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.406/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-QdIJ7dXjNHsRuFvVbEODVl8NgOEY5Ip2jxMCCavNP9Y=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.405/discord_game_utils/1/full.distro",
+        "hash": "sha256-o+zjv5zskYrhoFtHq2UnvKkPkg66JSCnhV1h210Bt+w=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.406/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_intents": {
-        "hash": "sha256-ZjVI/78+05sIeWkLguMPn9iQkdTynloJYgTZuFNKaio=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.405/discord_intents/1/full.distro",
+        "hash": "sha256-6aIKC5/mFx1Xy2hvckMGEZOJaZjbosbiccPVfvncZUg=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.406/discord_intents/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-H9CJRAzGw+xQGpO/7kc1BY7NSy80sqOxAsoOY92QMZc=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.405/discord_krisp/1/full.distro",
+        "hash": "sha256-AnVRy1f8PyTnHZ0xYtickRJFWcbvpQl5PKoCg3WlUxU=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.406/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-oqj7CWUg++zp4SZnUjztpOxSznm1dUz1YmdgljmoN1A=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.405/discord_modules/1/full.distro",
+        "hash": "sha256-VKN53f0QD8mavsVN1iJASDyBEbQWbrKzGMKCtZzoCFA=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.406/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_notifications": {
-        "hash": "sha256-2ecYCv2VSybC8rQQZF2ZnpNx1HFliubic87gX/tb3A8=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.405/discord_notifications/1/full.distro",
+        "hash": "sha256-kwzPD9lHU+IIoq44dF8rKs3fRqh5UI0N4uz2LC8UrGQ=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.406/discord_notifications/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-3aaqwwkrGJ7hHBKEsnZpuZzKeGfjbiJIHbpg8W+zuiU=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.405/discord_rpc/1/full.distro",
+        "hash": "sha256-YgeTVunMN9Rk5uodwkJclD43ApqzO/6dGad02XZtsgo=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.406/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-kNbKVxSt2uUhGP7YnBpbdA4AhwJ6M7oWpRgtajKDvIw=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.405/discord_spellcheck/1/full.distro",
+        "hash": "sha256-Wk9cUfZspD2PtcbyO7pmT/351SvNa7z+5bwP5kKlEuA=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.406/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-3iw1MeZQnuzXrDw6A6xGJIeYAMF6wKyOh2K9yHDuC+A=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.405/discord_utils/1/full.distro",
+        "hash": "sha256-G0WtNX4hbO4iB9Xz8rY43ZEmeSUFU0m3XlLrlOhAzZE=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.406/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-0Fn4yiGAc3Yb8G2K6xADTuXabB9r+IsTgMNFTGIsnEQ=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.405/discord_voice/1/full.distro",
+        "hash": "sha256-EzRy0SjuEzkMvFlH7w6GyVDEh22hSeikw7hD5s7lsw8=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.406/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_webauthn": {
-        "hash": "sha256-kLFIqxe60DylQUjno0gaPWZzM12J4NLHerVkpeT3pek=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.405/discord_webauthn/1/full.distro",
+        "hash": "sha256-fivCWaJhxbouKbhWPRgrXqv/7FKL+RpS8Qn9lIHngnc=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.406/discord_webauthn/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
-        "hash": "sha256-7SYKwoygMwadLfyrH5Tw9N5lt2UqauhKBbFC8loZrqg=",
-        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.405/discord_zstd/1/full.distro",
+        "hash": "sha256-IEHHrGPCcxWjKTPY7hYEQzk6Zh5UsC6rTCANgF77mjI=",
+        "url": "https://stable.dl2.discordapp.net/distro/app/stable/osx/universal/0.0.406/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "0.0.405"
+    "version": "0.0.406"
   }
 }
