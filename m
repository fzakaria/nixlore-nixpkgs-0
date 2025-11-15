From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] thunderbird-bin: drop i686-linux
Date: Sat, 15 Nov 2025 04:56:27 +0000
Message-ID: <461819.patch.156d46f7c851@nixpkgs.nixlore.dev>
In-Reply-To: <461819@nixpkgs.nixlore.dev>
References: <461819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461819/commits/156d46f7c851710e65e2cb5d0fec639ab4da8dfd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ff6ddf7dc789aa491b4c88b10475eabbaa7ccd49)
---
 .../networking/mailreaders/thunderbird-bin/default.nix           | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
index 6912941c68a1..8ff2179e8928 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
@@ -33,7 +33,6 @@ let
   inherit (generated) version sources;
 
   mozillaPlatforms = {
-    i686-linux = "linux-i686";
     x86_64-linux = "linux-x86_64";
   };
 
