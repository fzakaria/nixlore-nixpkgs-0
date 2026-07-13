From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] doc/rl-2611: note the whisparr version split
Date: Mon, 13 Jul 2026 22:21:35 +0000
Message-ID: <541612.patch.93518c0ad38e@nixpkgs.nixlore.dev>
In-Reply-To: <541612@nixpkgs.nixlore.dev>
References: <541612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541612/commits/93518c0ad38ede30dfdda789b90dad17d12074a8
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 36f2eda94a47..1f3d3d301f3a 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -283,6 +283,8 @@
 
   See https://nextcloud.com/blog/nextcloud-hub26-summer/ for more details on the new major version.
 
+- `whisparr` is now an alias for `whisparr_2`, and `whisparr_3` is now available.
+
 - `homebox` v0.26.0 introduced a new, required value to be set, `HBOX_AUTH_API_KEY_PEPPER`. If one is not provided the module will create one, it is recommended that you back this up as it is part of API Key generation and validation.
 
 - `nextpnr` introduced support for the nexus and gatemate architectures. Building support for each individual architecture can be configured using the package parameters.
