From: "Matthieu Moy" <git@matthieu-moy.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] auto-multiple-choice: add dependencies for email
Date: Thu, 15 Jan 2026 15:34:27 +0000
Message-ID: <480399.patch.29d45b3af52d@nixpkgs.nixlore.dev>
In-Reply-To: <480399@nixpkgs.nixlore.dev>
References: <480399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480399/commits/29d45b3af52dc1de17fac7798c8073c2d1e82a0b
X-GitHub-Login: FrostCoreAlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentionned in #288249 in the comments, this is needed to get the
email-sending feature to work. Before this commit, clicking reports -> send
displays an error message about missing Perl modules, which disapears with this
commit.

(cherry picked from commit e5d26a3425f3c8ff3d75bb0f3eee19a3143a4250)
---
 pkgs/by-name/au/auto-multiple-choice/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/au/auto-multiple-choice/package.nix b/pkgs/by-name/au/auto-multiple-choice/package.nix
index 9970abed7f32..7685bfc41b83 100644
--- a/pkgs/by-name/au/auto-multiple-choice/package.nix
+++ b/pkgs/by-name/au/auto-multiple-choice/package.nix
@@ -32,6 +32,10 @@ let
       CairoGObject
       DBDSQLite
       DBI
+      EmailAddress
+      EmailMIME
+      EmailSender
+      EmailSimple
       Glib
       GlibObjectIntrospection
       Gtk3
