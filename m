From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/61] doc/stdenv/platform-notes: update Xcode version to SDK version table
Date: Tue, 30 Sep 2025 01:44:49 +0000
Message-ID: <447364.patch.56ac9bffa3b5@nixpkgs.nixlore.dev>
In-Reply-To: <447364@nixpkgs.nixlore.dev>
References: <447364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447364/commits/56ac9bffa3b56b30fe01cd177bf04372dbf907c8
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/platform-notes.chapter.md | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
index a6174b3e2008..99d7cf33fa48 100644
--- a/doc/stdenv/platform-notes.chapter.md
+++ b/doc/stdenv/platform-notes.chapter.md
@@ -117,13 +117,10 @@ The following is a list of Xcode versions, the SDK version in Nixpkgs, and the a
 Check your package’s documentation (platform support or installation instructions) to find which Xcode or SDK version to use.
 Generally, only the last SDK release for a major version is packaged.
 
-| Xcode version      | SDK version        | Nixpkgs attribute            |
-|--------------------|--------------------|------------------------------|
-| 12.0–12.5.1        | 11.3               | `apple-sdk_11` / `apple-sdk` |
-| 13.0–13.4.1        | 12.3               | `apple-sdk_12`               |
-| 14.0–14.3.1        | 13.3               | `apple-sdk_13`               |
-| 15.0–15.4          | 14.4               | `apple-sdk_14`               |
-| 16.0               | 15.0               | `apple-sdk_15`               |
+| Xcode version      | SDK version        | Nixpkgs attribute             |
+|--------------------|--------------------|-------------------------------|
+| 15.0–15.4          | 14.4               | `apple-sdk_14` / `apple-sdk`  |
+| 16.0               | 15.0               | `apple-sdk_15`                |
 
 
 #### Darwin Default SDK versions {#sec-darwin-troubleshooting-darwin-defaults}
