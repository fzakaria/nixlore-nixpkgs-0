From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] Apply coding-style
Date: Sun, 03 Aug 2025 13:21:37 +0000
Message-ID: <430636.patch.5e8fd0c2ebdb@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/5e8fd0c2ebdb3f5874ac7e45d89619264686e79d
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/modules/filekeeper/FileKeeper.cpp              | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/filekeeper/FileKeeper.cpp b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/filekeeper/FileKeeper.cpp
index 9cd2bd38ca6b..a8ba361a0bd7 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/filekeeper/FileKeeper.cpp
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/filekeeper/FileKeeper.cpp
@@ -18,12 +18,12 @@
 
 #include "FileKeeper.h"
 
-#include <QProcess>
 #include <QDateTime>
+#include <QProcess>
 #include <QThread>
 
-#include <JobQueue.h>
 #include <GlobalStorage.h>
+#include <JobQueue.h>
 
 #include <utils/Logger.h>
 
@@ -33,9 +33,7 @@ FileKeeperJob::FileKeeperJob( QObject* parent )
 }
 
 
-FileKeeperJob::~FileKeeperJob()
-{
-}
+FileKeeperJob::~FileKeeperJob() {}
 
 
 QString
@@ -57,4 +55,4 @@ FileKeeperJob::setConfigurationMap( const QVariantMap& configurationMap )
     Q_UNUSED( configurationMap );
 }
 
-CALAMARES_PLUGIN_FACTORY_DEFINITION( FileKeeperJobFactory, registerPlugin<FileKeeperJob>(); )
+CALAMARES_PLUGIN_FACTORY_DEFINITION( FileKeeperJobFactory, registerPlugin< FileKeeperJob >(); )
