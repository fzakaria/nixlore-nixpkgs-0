From: "frederickshen" <frederickshen@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/oxidns: add release note
Date: Wed, 21 Oct 2026 07:27:01 +0000
Message-ID: <576717.patch.eba22ac88725@nixpkgs.nixlore.dev>
In-Reply-To: <576717@nixpkgs.nixlore.dev>
References: <576717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576717/commits/eba22ac887251b69ae42aa7eb85c0f8dd4f5e0e6
X-GitHub-Login: FrdrCkII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 3495963da6b2..8fe709d3073e 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -182,6 +182,8 @@
 
 - [Vouch Proxy](https://github.com/vouch/vouch-proxy), an SSO and OAuth / OIDC login solution for Nginx using the auth_request module. Available as [services.vouch-proxy](#opt-services.vouch-proxy.enable).
 
+- [OxiDNS](https://github.com/svenshi/oxidns), a high-performance, programmable DNS engine in Rust with flexible pipeline-based routing. Available as [services.oxidns](#opt-services.oxidns.enable).
+
 ## Backward Incompatibilities {#sec-release-26.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
