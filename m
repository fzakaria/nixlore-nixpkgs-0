From: "Benjamin Bugl" <benjamin.bugl@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] segger-jlink: Fix typo in update.py
Date: Mon, 22 Jun 2026 11:59:15 +0000
Message-ID: <534231.patch.5e60b82d4903@nixpkgs.nixlore.dev>
In-Reply-To: <534231@nixpkgs.nixlore.dev>
References: <534231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534231/commits/5e60b82d490323be8240b65956880504106071eb
X-GitHub-Login: benjaminbugl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/segger-jlink/update.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/segger-jlink/update.py b/pkgs/by-name/se/segger-jlink/update.py
index 9768927006ed..e4e75449cf27 100755
--- a/pkgs/by-name/se/segger-jlink/update.py
+++ b/pkgs/by-name/se/segger-jlink/update.py
@@ -30,7 +30,7 @@ def find_latest_jlink_version() -> str:
 
     soup = BeautifulSoup(response.text, 'html.parser')
 
-    jlink_download_tile = soup.find(lambda tag: tag.name == 'tbody' and "J-Link Software and Documentation pack" in tag.text)
+    jlink_download_tile = soup.find(lambda tag: tag.name == 'tbody' and "J-Link Software and Documentation Pack" in tag.text)
     version_select = jlink_download_tile.find('select')
     version = next(o.text for o in version_select.find_all('option'))
 
