From: "Konstantin Alekseev" <konstantin@kotify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs-openjdk-updater: ignore new lint failure
Date: Fri, 14 Aug 2026 03:56:04 +0000
Message-ID: <552513.patch.51c9674b0e31@nixpkgs.nixlore.dev>
In-Reply-To: <552513@nixpkgs.nixlore.dev>
References: <552513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552513/commits/51c9674b0e31675d62e135a356c98c671a69eb2f
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ruff 0.16 enables CPY001 under the existing ALL rule selection. Ignore the copyright-notice rule because this project does not configure a required notice.

Assisted-by: Codex (GPT-5)
---
 .../nixpkgs-openjdk-updater/pyproject.toml                      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixpkgs-openjdk-updater/nixpkgs-openjdk-updater/pyproject.toml b/pkgs/by-name/ni/nixpkgs-openjdk-updater/nixpkgs-openjdk-updater/pyproject.toml
index 29f1f3623429..1a86fb7baedc 100644
--- a/pkgs/by-name/ni/nixpkgs-openjdk-updater/nixpkgs-openjdk-updater/pyproject.toml
+++ b/pkgs/by-name/ni/nixpkgs-openjdk-updater/nixpkgs-openjdk-updater/pyproject.toml
@@ -28,7 +28,7 @@ line-length = 80
 
 [tool.ruff.lint]
 select = ["ALL"]
-ignore = ["COM812", "D203", "D213", "ISC001", "T201", "S607"]
+ignore = ["COM812", "CPY001", "D203", "D213", "ISC001", "T201", "S607"]
 allowed-confusables = ["’"]
 
 [tool.ruff.format]
