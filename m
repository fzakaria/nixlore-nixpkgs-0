From: "fyxae" <fyxae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auto-cpufreq: relax urwid
Date: Sun, 24 Aug 2025 06:43:12 +0000
Message-ID: <436381.patch.b64de85592d5@nixpkgs.nixlore.dev>
In-Reply-To: <436381@nixpkgs.nixlore.dev>
References: <436381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436381/commits/b64de85592d5162f817666c819c359d2701cf7a2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/auto-cpufreq/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/au/auto-cpufreq/package.nix b/pkgs/by-name/au/auto-cpufreq/package.nix
index 8f26f63605e5..b2c5c3443e91 100644
--- a/pkgs/by-name/au/auto-cpufreq/package.nix
+++ b/pkgs/by-name/au/auto-cpufreq/package.nix
@@ -63,6 +63,8 @@ python3Packages.buildPythonPackage rec {
     requests
   ];
 
+  pythonRelaxDeps = [ "urwid" ];
+
   nativeBuildInputs = [
     gobject-introspection
     wrapGAppsHook3
