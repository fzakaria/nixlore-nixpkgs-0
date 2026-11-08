From: "Derek" <derek@hl521.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anydesk: fix source hashes for 8.1.0
Date: Sun, 08 Nov 2026 17:41:35 +0000
Message-ID: <585018.patch.2a8ab0a0f72d@nixpkgs.nixlore.dev>
In-Reply-To: <585018@nixpkgs.nixlore.dev>
References: <585018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585018/commits/2a8ab0a0f72d01ff045f19f89852081ede6aeed1
X-GitHub-Login: HotelLima521
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AnyDesk updated tarballs on their website despite being on version 8.1.0. Due to them not changing the version of the packages, the hashes no longer match.
---
 pkgs/by-name/an/anydesk/pin.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/anydesk/pin.json b/pkgs/by-name/an/anydesk/pin.json
index 696d020e7ed6..094b142df38b 100644
--- a/pkgs/by-name/an/anydesk/pin.json
+++ b/pkgs/by-name/an/anydesk/pin.json
@@ -1,5 +1,5 @@
 {
   "version": "8.1.0",
-  "x86_64-linux": "sha256-ImFfGsiqT5qy+nNE44NYvGIp5+C5c7e3+6BISDNgENs=",
-  "aarch64-linux": "sha256-kAAAtJ+X5mZD/Jj2iL4rCcjmdE94qKTlp1oFdTaam2o="
+  "x86_64-linux": "sha256-zS5P2eyTHZY7cBW8mQ2Q6M0lXcx9VZZTtpG3Bb6u7IQ=",
+  "aarch64-linux": "sha256-l0km/Ye6w1oL/j2ruC6oHMJc4uwSNqoMe9MkAEIwqhI="
 }
