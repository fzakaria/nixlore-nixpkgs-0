From: "silenium-dev" <me@silenium-dev.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidsdk: add google_atd and aosp_atd system-image types
Date: Fri, 06 Nov 2026 20:52:51 +0000
Message-ID: <584154.patch.8f8f9baf6289@nixpkgs.nixlore.dev>
In-Reply-To: <584154@nixpkgs.nixlore.dev>
References: <584154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584154/commits/8f8f9baf6289d731ab71ac243aaddca693798283
X-GitHub-Login: silenium-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

atd images are stripped down versions for automated testing, useful for CI where no manual interaction is required
---
 .../mobile/androidenv/fetchrepo.sh            |    2 +-
 pkgs/development/mobile/androidenv/repo.json  | 3183 +++++++++++++----
 pkgs/development/mobile/androidenv/update.rb  |    2 +
 3 files changed, 2503 insertions(+), 684 deletions(-)

[nixlore: this patch is 272510 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/mobile/androidenv/fetchrepo.sh b/pkgs/development/mobile/androidenv/fetchrepo.sh
diff --git a/pkgs/development/mobile/androidenv/repo.json b/pkgs/development/mobile/androidenv/repo.json
diff --git a/pkgs/development/mobile/androidenv/update.rb b/pkgs/development/mobile/androidenv/update.rb

The whole patch: https://github.com/NixOS/nixpkgs/commit/8f8f9baf6289d731ab71ac243aaddca693798283.patch
