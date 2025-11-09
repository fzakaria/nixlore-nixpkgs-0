From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/notify_push: add release notes entry
Date: Sun, 09 Nov 2025 13:01:20 +0000
Message-ID: <460044.patch.3dbf61664ae1@nixpkgs.nixlore.dev>
In-Reply-To: <460044@nixpkgs.nixlore.dev>
References: <460044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460044/commits/3dbf61664ae11987bd98547dbd6632d80b2da71c
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2511.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 0b53ba5cd2a2..f900ec73cd8c 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -192,6 +192,8 @@
 
 - The `services.polipo` module has been removed as `polipo` is unmaintained and archived upstream.
 
+- `services.nextcloud.notify_push.enable` now installs the notify_push app. Therefore the appstore is now disabled when using `notify_push`. See `services.nextcloud.appstoreEnable`.
+
 - `boot.enableContainers` is only turned on when a declarative NixOS container is defined in `containers`.
   If you use the `nixos-container` tool for imperative container management, set `boot.enableContainers = true;` explicitly.
 
