From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_096/100]_fixup!_gnome-initial-setup:_48.1_=E2=86=92_49.b?= =?utf-8?q?eta.1?=
Date: Sat, 04 Oct 2025 22:30:20 +0000
Message-ID: <448659.patch.9b570c39ce15@nixpkgs.nixlore.dev>
In-Reply-To: <448659@nixpkgs.nixlore.dev>
References: <448659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448659/commits/9b570c39ce152663ab4e4bd900eb5c07799e2711
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3bd1ceca3cb44b1a01616969bc9d94dbeeff3e55)
---
 pkgs/by-name/gn/gnome-initial-setup/0001-fix-paths.patch | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-initial-setup/0001-fix-paths.patch b/pkgs/by-name/gn/gnome-initial-setup/0001-fix-paths.patch
index f3cd9f6f0427..f429b4830144 100644
--- a/pkgs/by-name/gn/gnome-initial-setup/0001-fix-paths.patch
+++ b/pkgs/by-name/gn/gnome-initial-setup/0001-fix-paths.patch
@@ -25,15 +25,6 @@ index 196abf6..613d0e5 100644
  	g_spawn_command_line_async (commandline, NULL);
  	g_free (commandline);
  
-@@ -831,7 +831,7 @@ cc_input_chooser_class_init (CcInputChooserClass *klass)
-                 g_param_spec_string ("showing-extra", "", "", "",
-                                      G_PARAM_READABLE | G_PARAM_STATIC_STRINGS);
- 
--	signals[CHANGED] = 
-+	signals[CHANGED] =
- 		g_signal_new ("changed",
- 			      G_TYPE_FROM_CLASS (object_class),
- 			      G_SIGNAL_RUN_FIRST,
 diff --git a/gnome-initial-setup/pages/timezone/tz.h b/gnome-initial-setup/pages/timezone/tz.h
 index a2376f8..5cb7bc9 100644
 --- a/gnome-initial-setup/pages/timezone/tz.h
