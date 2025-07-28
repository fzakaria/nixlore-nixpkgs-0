From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mattermost: disable another S3 test
Date: Mon, 28 Jul 2025 01:23:39 +0000
Message-ID: <428962.patch.ad914f55dce5@nixpkgs.nixlore.dev>
In-Reply-To: <428962@nixpkgs.nixlore.dev>
References: <428962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428962/commits/ad914f55dce51c7b8c982e9c0f3d98282595f823
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This new test requires S3, so get rid of it.
---
 pkgs/by-name/ma/mattermost/tests.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/mattermost/tests.nix b/pkgs/by-name/ma/mattermost/tests.nix
index 77563b6210ed..98e296f74546 100644
--- a/pkgs/by-name/ma/mattermost/tests.nix
+++ b/pkgs/by-name/ma/mattermost/tests.nix
@@ -89,6 +89,7 @@ mattermost.overrideAttrs (
       "TestS3TestConnection"
       "TestS3FileBackendTestSuite"
       "TestS3FileBackendTestSuiteWithEncryption"
+      "TestWriteFileVideoMimeTypes"
 
       # Mail tests (needs a SMTP server)
       "TestSendMailUsingConfig"
