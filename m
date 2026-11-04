From: =?utf-8?b?4Y6g4Y6hLiDQhc+1cmfPtSDRtGljdG9y?= <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/manual: add the redirect of the new casdoor section
Date: Wed, 04 Nov 2026 04:51:29 +0000
Message-ID: <582989.patch.c905376565a1@nixpkgs.nixlore.dev>
In-Reply-To: <582989@nixpkgs.nixlore.dev>
References: <582989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582989/commits/c905376565a1a0babac823f37bebe33102297620
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The manual checks that every anchor of the documentation has an entry in
the redirects file, so the new section of the Casdoor documentation needs
one.

Assisted-by: AI Special Model IT-ZONE/Abracadabra version 0.0.00000001
---
 nixos/doc/manual/redirects.json | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 3510b9166cc6..6aa82b11eb3b 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -8,6 +8,9 @@
   "module-services-casdoor-extra-configuration": [
     "index.html#module-services-casdoor-extra-configuration"
   ],
+  "module-services-casdoor-further-settings": [
+    "index.html#module-services-casdoor-further-settings"
+  ],
   "module-services-casdoor-initial-data": [
     "index.html#module-services-casdoor-initial-data"
   ],
