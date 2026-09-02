From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] discord: update variouse
Date: Wed, 02 Sep 2026 19:37:50 +0000
Message-ID: <559257.patch.cd4636e8f728@nixpkgs.nixlore.dev>
In-Reply-To: <559257@nixpkgs.nixlore.dev>
References: <559257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559257/commits/cd4636e8f728ef56135844aa81e4928cf4aae269
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit acd42e97ecdf3dd848b1fab9aa2ac0e8887d0a31)
---
 .../instant-messengers/discord/sources.json   | 260 +++++++++---------
 1 file changed, 130 insertions(+), 130 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/sources.json b/pkgs/applications/networking/instant-messengers/discord/sources.json
index d407482447da..0822977a4a5b 100644
--- a/pkgs/applications/networking/instant-messengers/discord/sources.json
+++ b/pkgs/applications/networking/instant-messengers/discord/sources.json
@@ -1,153 +1,153 @@
 {
   "linux-canary": {
     "distro": {
-      "hash": "sha256-fKTr5/vkjP7sCc1yrS0kOVmi2OrqIVb2JL2RPUsqQnw=",
-      "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1627/full.distro"
+      "hash": "sha256-wVyW1GrvmMEM/btexjTf2uFkTt7GNG+dkI3C+dWnrJQ=",
+      "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1635/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_arborium": {
-        "hash": "sha256-8phc8K4TUv4mt2ntoYlaBRg4RtFuVcrfirY64Qp+ZBk=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1627/discord_arborium/1/full.distro",
+        "hash": "sha256-F5zZEtp67OAUM4gLtV0Uhsy4Gj1eqX7vBjIlOn/GzNI=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1635/discord_arborium/1/full.distro",
         "version": 1
       },
       "discord_cloudsync": {
-        "hash": "sha256-jFtuRcUn+fKYUN2wkiptosbKl/7e1CVmeVUtHyJ8MY8=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1627/discord_cloudsync/1/full.distro",
+        "hash": "sha256-Tic8LFWOoX4AyiGmMwYwCr6T807aXLYbamW72/bZwN4=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1635/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-2dUsisCRQjwtD/d1q0PiN3XK8cDNnzvxznOTJNcTGKY=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1627/discord_desktop_core/1/full.distro",
+        "hash": "sha256-zSF6kyKXzCERAEx8LslGt/YYPtWXNgr2Kdpj0Yx05F0=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1635/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-JceufgMU2nH2aogafb5Is7gLd0h9ni78kTbuYOlJaHQ=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1627/discord_dispatch/1/full.distro",
+        "hash": "sha256-8jJd14m9a3eias4cMCT1wRnu1aT8dzXUXCv5dAMLxN8=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1635/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-3mLWumzibVOYtYS1rbn4erJeulxy5ZtfCRLQaAqeAps=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1627/discord_erlpack/1/full.distro",
+        "hash": "sha256-uhrQCnQC4Dm/XkoYRqVzjUvweYabsJxQrA2LtUxQ7Ac=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1635/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-g4pNJtLQXSnKeFZsZFERZo/3miCWAQVVQlP7rpb7t3s=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1627/discord_game_utils/1/full.distro",
+        "hash": "sha256-32OQHDin9330UsgJ6JYWkT2dv+ToyWzbBpxMKnjxEQY=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1635/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-NLgteYsBOypnUODnWpXqc/qR4XDKDo82MCzohhcggxA=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1627/discord_krisp/1/full.distro",
+        "hash": "sha256-2SfBfbzwcl2yhKikIiaw95qqixa/hm8apwhVnks/3cM=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1635/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-BQrgr95SnpYlD1d35UbNo1OAOB5sbfyHK+AUVSgOplg=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1627/discord_modules/1/full.distro",
+        "hash": "sha256-PmTRUml1bZY45GNEfZqMWDl3eNHdGrkM2f/kASSoFEQ=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1635/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-bEPGrW2uzYm3hgTRuEsGZvdo3mnT2Qg2rp8sHV1aRNc=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1627/discord_rpc/1/full.distro",
+        "hash": "sha256-n4WUN1e2mYwyd4TEa5AEOFv9OhXlimkTCNe6cWucH3s=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1635/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-L3XrGaU5dHyNTjRvzFsLpgnARNZyxPrtJnHgnwtphR0=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1627/discord_spellcheck/1/full.distro",
+        "hash": "sha256-koi/kVLiq9lSGlhiCXl2Cbw0O812+PPkgC2aBH0kKwU=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1635/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-DxcXM3/jx6yu6KQTTSxvkNs0EI/9Dn7iebvjAo66r5M=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1627/discord_utils/1/full.distro",
+        "hash": "sha256-c9HSxlOz9RMvwSie5nEjHsI51cLyC+mInQrSwFbuHAo=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1635/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-z7WvZ6A33ohjpxfw4v+gK36juG1aDppAvV0piBSWheE=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1627/discord_voice/1/full.distro",
+        "hash": "sha256-KBesDj1E++Ty2JO3CXKr81RR4DOfL+26sYi1F6oZJfo=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1635/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
-        "hash": "sha256-KFVV6YOezaxUMXpIfefTVndwgrPNlFwuIV2XPu5PDL0=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1627/discord_zstd/1/full.distro",
+        "hash": "sha256-Q5KpWnY3TaE9R9qXw/1E1m5wu1UXegFlfWY7rh2iQ3g=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/linux/x64/1.0.1635/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "1.0.1627"
+    "version": "1.0.1635"
   },
   "linux-development": {
     "distro": {
-      "hash": "sha256-zfiZMsEHhOGllXh6YiWuor42QfIKjCNTho9tie1lKmQ=",
-      "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1006/full.distro"
+      "hash": "sha256-yrpyHVaPpM5uPbB+iCApdeQmkyyGaqN1LrT6ZYHbhbY=",
+      "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1008/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_arborium": {
-        "hash": "sha256-rOrOSnL08Qx3t7B1I7yf3rn35ABpNbBiIqQy/GlakW8=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1006/discord_arborium/1/full.distro",
+        "hash": "sha256-ONuhQI6g6BmU+TpWAPlijXyqn3nIvaPkT0sydfxvZao=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1008/discord_arborium/1/full.distro",
         "version": 1
       },
       "discord_cloudsync": {
-        "hash": "sha256-x+GMHorLVMKcmoxONHqerudU+HQbkJR+3tTCdlnbJsM=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1006/discord_cloudsync/1/full.distro",
+        "hash": "sha256-KOOtLoQpgQN+ZB6jJ/dHVX6GsdY+Rwbs6Lg7XAaIMs8=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1008/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-Zw7Shd9h/JUKEhzxzydx0hF+6xrp4QZfpyfaZ2D/rzw=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1006/discord_desktop_core/1/full.distro",
+        "hash": "sha256-OFRRyIG92N+w0uH5i4oKrQjfaSMFLn1+XdCQlx2MLhQ=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1008/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-6ASiSKT/okH1XAi+Pq7K4pJA15hy1rTRLee38ZQtZHg=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1006/discord_dispatch/1/full.distro",
+        "hash": "sha256-LPnrtss4ahqkSsJLbi7oNv4w6fGtRYEbwwJAkM6lXDs=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1008/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-fQyflEjpuY4rYPWG44dDZ9RCm9WMucrNmM86sO1ooL0=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1006/discord_erlpack/1/full.distro",
+        "hash": "sha256-W8qd42fl2vbwC0QR4QrJjPC+mgT/a7aZ0C9IRNOOlI8=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1008/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-wQfRqLrY1AxHyas8qCtLGqjXYB41uad8landaQUpgWA=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1006/discord_game_utils/1/full.distro",
+        "hash": "sha256-IMqtXTj2vZKhRpS/WstkhLDjltFFXlGEOqbaz6ex+5I=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1008/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-bAAAyPjM/Q6cnxQij/zO5x63wlv6NDwezKpp7HOM08g=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1006/discord_krisp/1/full.distro",
+        "hash": "sha256-AoKbpqRFOZDNDOFSJegmvRbTKnQeLWmLYXA5XNZz3qE=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1008/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-x5wbM3RHr0LO5bCK+e/0UCBc2DdKoWp/9CYdXQ6zdFA=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1006/discord_modules/1/full.distro",
+        "hash": "sha256-itja8snUwlNzic87xWv9LM3ppB63QlzZalOyCdNELsE=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1008/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-+BFXqTDJKrUf2wWHc+O6croSuIQnu0LAr/mxEJnff+k=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1006/discord_rpc/1/full.distro",
+        "hash": "sha256-Lj+Cwc8M1nyIlMwQryv8tmw9Doyq/tYBqG9KFCW1Zh4=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1008/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-C/foWHzEyvoFVX6KLOhlN58qCljn2CnaL6iNj5g2l+E=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1006/discord_spellcheck/1/full.distro",
+        "hash": "sha256-QU4mP0bNQHh/+Y18vI8jsTDSmTlRGbnDjU41gjSfYTg=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1008/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-N4twRDAPHb53m0XovQPrrUQu+uNMTnThxajEeAgjq9s=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1006/discord_utils/1/full.distro",
+        "hash": "sha256-Eua48+eBqqsFXJZnfM6mup3PstbdOt/1IxL/THhM+l0=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1008/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-vUkoGmVokO7PN3bm2+ZFDF0VKxPwyOySAXEgcGnCw6c=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1006/discord_voice/1/full.distro",
+        "hash": "sha256-QNYGjzAsete+b2i4izZxGGiqBj70IX33SLdFYNQHR1g=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1008/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
-        "hash": "sha256-thGh50fP/fiVhCpbzDUWidrpsB5AXuXv5TSaDpPhmN8=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1006/discord_zstd/1/full.distro",
+        "hash": "sha256-3z2OmC0r9JpkzcDOPWwNlK+qrgyaQjKn7rkB+Jb/XGY=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/linux/x64/1.0.1008/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "1.0.1006"
+    "version": "1.0.1008"
   },
   "linux-ptb": {
     "distro": {
@@ -301,183 +301,183 @@
   },
   "osx-canary": {
     "distro": {
-      "hash": "sha256-UP/fCbqWT/dvpcWNYR/5n/XuqmVpAhCxjYaHWvk2Cjg=",
-      "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/full.distro"
+      "hash": "sha256-6zmHOjqyBufB6xXawxcSJKoQm1pWdYkIp5ISAeHjfe0=",
+      "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1259/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_arborium": {
-        "hash": "sha256-3VO8JC7ebIzMziyhH6brav7p8TtPbl4sq61pPbJOMzc=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_arborium/1/full.distro",
+        "hash": "sha256-jy9RTaxyDXIpZbdC+5bx9uju0PeDxQaNTKgxFzVIZpM=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1259/discord_arborium/1/full.distro",
         "version": 1
       },
       "discord_cloudsync": {
-        "hash": "sha256-kLSGxgA7S3v+xeZBtGgN0khkxdh9hcbrsGlyVBjw1cE=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_cloudsync/1/full.distro",
+        "hash": "sha256-TV5AuV66V9CI7K9leE3sO569mGYLXnloaUz621Wg1Ow=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1259/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-Nhi6krB47b1VDk0CgAnwA+PvstX6gLcLbZImqf0c9HU=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_desktop_core/1/full.distro",
+        "hash": "sha256-DNiXFsfr0KZbeoZbMNdZr8rEu1kqosTVlMBw8N7UvzI=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1259/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-cH4vazbRvhzI9YqlTgCDRAxIkw4qVX4cOV5dtlxMeuY=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_dispatch/1/full.distro",
+        "hash": "sha256-908gzkHlwxHhoipBf2KveaKEQQTg+KMCID0smEM4SWw=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1259/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-x2DM3JHnpQ2+Wt4rceU5Z0mtxzUuXH/oE4z1ca3QAGY=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_erlpack/1/full.distro",
+        "hash": "sha256-k29XwPhAnWFK9Y2KkXHI5LoRZuUAmF464OMQvSD8kzw=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1259/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-kih79540futkJFSWoTejizyJxB/Mf3K3nxATdXm2x6s=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_game_utils/1/full.distro",
+        "hash": "sha256-vsPbERMnUxRFaQi/4K6ncqpvUshKN1q8boE2RUne0j0=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1259/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_intents": {
-        "hash": "sha256-vr7+4hRAyxys6CT5o/x0fIwdjETu09d/RCtSVlz2mEU=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_intents/1/full.distro",
+        "hash": "sha256-QG63psMwtqLpVxUhL5Qw89kyyAafzRIFC2u8pMmzyS0=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1259/discord_intents/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-Dspe24q4z9/bBSoc6N7Z5w8GPFNIkkjYMAroRupehqI=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_krisp/1/full.distro",
+        "hash": "sha256-t6GDZyGfX5YLvSBaNRFzaMOsdYHEX3XoX2yXQr1STKs=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1259/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-eYq4mX8RREjp/xR14Rv8U+bJaabaE9rq+vDRQvzQqH0=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_modules/1/full.distro",
+        "hash": "sha256-lvD9cYkx4qV2dPC880HEYmyE3cR3kQOCnLzHFin+nec=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1259/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_notifications": {
-        "hash": "sha256-J9EfoyGE2Ft1SSWrOGVfyJ/Ib/bc1uiyt9cD69tXUQM=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_notifications/1/full.distro",
+        "hash": "sha256-zCpbLLX6VSkTbltrJTViCRmnR3dBxeU8rcPhOCxl2LQ=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1259/discord_notifications/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-gk89NCtK0LLqRANigvkdjEHTjpRvnKm6fc0+pt54IEo=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_rpc/1/full.distro",
+        "hash": "sha256-urpWdkMSqKioIOxpdjNT3JJZcikDvs0dSsVUkUG4PY0=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1259/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-hDDSdkjDgz08vZ6BN1jZVh31bJsRGHsenYCWXyd3WK8=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_spellcheck/1/full.distro",
+        "hash": "sha256-/50/mm6byljJ8MC6SalU+lRggcF1CKy9cwclpbMsrAk=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1259/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-vTPvAY0RQP3vJTp8QhyYY03ZVEgumIhSIP4ngTPlvKs=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_utils/1/full.distro",
-        "version": 1
+        "hash": "sha256-zXams2ljKyMGgco9hvSQHC3HD42TQCVKfMyG/PF9ubw=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1259/discord_utils/5/full.distro",
+        "version": 5
       },
       "discord_voice": {
-        "hash": "sha256-Xc7M38bbRC1ZlxMk0XkCdW0edyWVcfzOrsd7YLb39MY=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_voice/1/full.distro",
-        "version": 1
+        "hash": "sha256-waDSMuxHPQLNzTdIzoELL0erZjFJej4KWOIYzSDVNvU=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1259/discord_voice/2/full.distro",
+        "version": 2
       },
       "discord_webauthn": {
-        "hash": "sha256-XQhYnvKtsmiDKxT7V3yUOx360kUXYLfdEBgMAz02xN4=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_webauthn/1/full.distro",
+        "hash": "sha256-YhBNYnuXHlr17VqnOpMlH0p4TyDMZmr63Y0v/1efwJk=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1259/discord_webauthn/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
-        "hash": "sha256-MgkmX1D2KMeCHz1owh0b2ZUWPfWrEmlbiqYr9a1VDp0=",
-        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1256/discord_zstd/1/full.distro",
+        "hash": "sha256-xN5RNiSGDbpt7qrJkhhf4cn3XA/Z2P/Ro1xdkBulzB4=",
+        "url": "https://canary.dl2.discordapp.net/distro/app/canary/osx/universal/0.0.1259/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "0.0.1256"
+    "version": "0.0.1259"
   },
   "osx-development": {
     "distro": {
-      "hash": "sha256-ZijJyatJvrcSWu5Iq4tYIv+i1D7Hgqz3kH+o4BYbhUo=",
-      "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/full.distro"
+      "hash": "sha256-5kbK9PeDcx16e8R1cdvy5UTPfurhJw9G6M4N09XDczU=",
+      "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1015/full.distro"
     },
     "kind": "distro",
     "modules": {
       "discord_arborium": {
-        "hash": "sha256-XtUrMBmI+g9fbzsDsSSfwFL1piRxWIONHaPiZTQmpmo=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_arborium/1/full.distro",
+        "hash": "sha256-SePXBJQn09OPdGk8C1kkNSWz35GXi18PJn6Uj9xzR0w=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1015/discord_arborium/1/full.distro",
         "version": 1
       },
       "discord_cloudsync": {
-        "hash": "sha256-3L48hdOQ+Lq5rnNBzBy/HGqmmx4Wyt50YdJGxfx3h7s=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_cloudsync/1/full.distro",
+        "hash": "sha256-oTarTEo+9DXqiA4vFObY7Db/TXvOGQs0iVi1LLNmalQ=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1015/discord_cloudsync/1/full.distro",
         "version": 1
       },
       "discord_desktop_core": {
-        "hash": "sha256-aMMoX5ODlBb1bAAp+3A9OLLxIo1kmTsPF+47zs//Gu4=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_desktop_core/1/full.distro",
+        "hash": "sha256-EsGnAbLFwGZxvVu2vQdOLqwHDFRt2tItlsaSdQ835NA=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1015/discord_desktop_core/1/full.distro",
         "version": 1
       },
       "discord_dispatch": {
-        "hash": "sha256-gJ/KtS9qjy+FmVHxpNR6XkmcwA2nOjmBWHU3sUCehLw=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_dispatch/1/full.distro",
+        "hash": "sha256-X9Fln640uCRnnpg09U5o32uDiCDwoizjck7VNcwY1W0=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1015/discord_dispatch/1/full.distro",
         "version": 1
       },
       "discord_erlpack": {
-        "hash": "sha256-+0ExSIVvMQWGboVYYng0Ncr+MjrmOF/7xZ7a1KvIsZg=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_erlpack/1/full.distro",
+        "hash": "sha256-v1uDvFN/lwwgDsIpVfQyNiuaSBsgsCrkQhT1uwSzBXY=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1015/discord_erlpack/1/full.distro",
         "version": 1
       },
       "discord_game_utils": {
-        "hash": "sha256-RcVLZYzA+jS7n8xXS+f+pkQ+f2w3hi0qIZh2zPUQCuc=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_game_utils/1/full.distro",
+        "hash": "sha256-hLFkB034tOioo8QqSESbExeKvYQWO4lFK83gyNqfODk=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1015/discord_game_utils/1/full.distro",
         "version": 1
       },
       "discord_intents": {
-        "hash": "sha256-1MUzJopQ/BED9UMur65DJWFCkgrw3Xlu4Y3ItBX/TW0=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_intents/1/full.distro",
+        "hash": "sha256-l8XAfLol1w9UdPz0sYbZF5DBjEAalM7+pugIwZdIiKE=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1015/discord_intents/1/full.distro",
         "version": 1
       },
       "discord_krisp": {
-        "hash": "sha256-utIdxi9tyR7cvYDBACWunNABKk0vtr/cjI5jIYvquLc=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_krisp/1/full.distro",
+        "hash": "sha256-EUKEYMfWE7BF2ttIvhyJFnJQ2dhXqXphTT1QQjQz/iQ=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1015/discord_krisp/1/full.distro",
         "version": 1
       },
       "discord_modules": {
-        "hash": "sha256-EMQ9e+gFZIOnG1SS9Q+h0lB1yo+ByULyT/H5twNOU/w=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_modules/1/full.distro",
+        "hash": "sha256-YdUOQ+JcpHDBc7HQsm8iQ60a8Afa4M000AcerwhHqT0=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1015/discord_modules/1/full.distro",
         "version": 1
       },
       "discord_notifications": {
-        "hash": "sha256-ai+CIMOiPFswrVSB3J46VXgDpuRHPQqFDAYL4RnrWzo=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_notifications/1/full.distro",
+        "hash": "sha256-ku7VBMlahg0WHlv6FoLgyqPMKJwcJU5HzaigW+8qL0g=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1015/discord_notifications/1/full.distro",
         "version": 1
       },
       "discord_rpc": {
-        "hash": "sha256-rVokXOQnMUb75i3nenmHHdbM1UuXjFe+F3J8DU/2/dg=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_rpc/1/full.distro",
+        "hash": "sha256-YiZ/PJyP0qHpRxHjguS3XWtwYlnl9Wf19IoToEIyFOA=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1015/discord_rpc/1/full.distro",
         "version": 1
       },
       "discord_spellcheck": {
-        "hash": "sha256-TYUVId8Y4kcNLIde54M8N4zFntdY9QhRKXZQ3JcxfMY=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_spellcheck/1/full.distro",
+        "hash": "sha256-6adzIekyegQdXwBkd8jgmhJIl8RwmQs4kxQe1iuTbJ4=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1015/discord_spellcheck/1/full.distro",
         "version": 1
       },
       "discord_utils": {
-        "hash": "sha256-mQ786DyCLgT8yNR/roX3mSrfa0k+Oze7/zNsp2CZCIU=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_utils/1/full.distro",
+        "hash": "sha256-y/sDjwW2VHJmLfhFORQwzR/fyV65RmyDI1AsWGJdX8w=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1015/discord_utils/1/full.distro",
         "version": 1
       },
       "discord_voice": {
-        "hash": "sha256-6DxoYnWBGUUSX4Qrfa8WaSjo8UNHm2/W6I3dC7P7XjY=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_voice/1/full.distro",
+        "hash": "sha256-prXIjXQAR5IvOMf+eezdBltr9rKN+EOKjEM6sEpNgO0=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1015/discord_voice/1/full.distro",
         "version": 1
       },
       "discord_webauthn": {
-        "hash": "sha256-U79yaA+TZfTXtjBfYe++OpDJbdB83J58FXLnPA3ACU0=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_webauthn/1/full.distro",
+        "hash": "sha256-5ngUr7GKUW372bvByaP0Dy3EEsSHJS2DPwcITOIFjfA=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1015/discord_webauthn/1/full.distro",
         "version": 1
       },
       "discord_zstd": {
-        "hash": "sha256-KHKEBdo5E6p8CzIGBDBYXbT1eDIkjWy1IyZKRlLA9lk=",
-        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1013/discord_zstd/1/full.distro",
+        "hash": "sha256-V6lNy0S9ECxQBSVa8Ly1gqdV5pBXpwvqKlnStxp57cE=",
+        "url": "https://development.dl2.discordapp.net/distro/app/development/osx/universal/1.0.1015/discord_zstd/1/full.distro",
         "version": 1
       }
     },
-    "version": "1.0.1013"
+    "version": "1.0.1015"
   },
   "osx-ptb": {
     "distro": {
