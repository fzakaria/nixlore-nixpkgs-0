From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] Apply coding-style
Date: Sun, 03 Aug 2025 13:21:38 +0000
Message-ID: <430636.patch.b33d20ab5bd3@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/b33d20ab5bd383ba58056f345d28d57e59a1487c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/modules/freebsddisk/FreeBSDDiskViewStep.cpp           | 4 ++--
 .../src/modules/freebsddisk/FreeBSDDiskViewStep.h             | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/freebsddisk/FreeBSDDiskViewStep.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/freebsddisk/FreeBSDDiskViewStep.cpp
index d636953fbf91..11d4a85ffb1a 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/freebsddisk/FreeBSDDiskViewStep.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/freebsddisk/FreeBSDDiskViewStep.cpp
@@ -12,7 +12,7 @@
  *
  *   You should have received a copy of the GNU General Public License
  *   along with Calamares. If not, see <http://www.gnu.org/licenses/>.
- * 
+ *
  *   SPDX-FileCopyrightText: 2020 Adriaan de Groot <groot@kde.org>
  *   SPDX-License-Identifier: GPL-3.0-or-later
  *   License-Filename: LICENSES/GPL-3.0
@@ -36,7 +36,7 @@ FreeBSDDiskViewStep::prettyName() const
 void
 FreeBSDDiskViewStep::setConfigurationMap( const QVariantMap& configurationMap )
 {
-    Calamares::QmlViewStep::setConfigurationMap( configurationMap ); // call parent implementation last
+    Calamares::QmlViewStep::setConfigurationMap( configurationMap );  // call parent implementation last
 }
 
 CALAMARES_PLUGIN_FACTORY_DEFINITION( FreeBSDDiskViewStepFactory, registerPlugin< FreeBSDDiskViewStep >(); )
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/freebsddisk/FreeBSDDiskViewStep.h b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/freebsddisk/FreeBSDDiskViewStep.h
index dd7dd85371c5..ba19a0175e3a 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/freebsddisk/FreeBSDDiskViewStep.h
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/freebsddisk/FreeBSDDiskViewStep.h
@@ -12,7 +12,7 @@
  *
  *   You should have received a copy of the GNU General Public License
  *   along with Calamares. If not, see <http://www.gnu.org/licenses/>.
- * 
+ *
  *   SPDX-FileCopyrightText: 2020 Adriaan de Groot <groot@kde.org>
  *   SPDX-License-Identifier: GPL-3.0-or-later
  *   License-Filename: LICENSES/GPL-3.0
@@ -35,7 +35,7 @@ public:
     virtual ~FreeBSDDiskViewStep() override;
 
     QString prettyName() const override;
-    
+
     void setConfigurationMap( const QVariantMap& configurationMap ) override;
 };
 
