From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 93/95] fixup! gst_all_1.gst-plugins-rs: disable tests
Date: Sat, 23 Aug 2025 07:46:45 +0000
Message-ID: <436107.patch.a720fcdfe185@nixpkgs.nixlore.dev>
In-Reply-To: <436107@nixpkgs.nixlore.dev>
References: <436107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436107/commits/a720fcdfe185029978b423d5130d90229e0ad9f2
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, my bad, I should've tested that the patches apply.
It's a different version.
---
 .../libraries/gstreamer/rs/ignore-tests.patch | 30 ++-----------------
 1 file changed, 2 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/rs/ignore-tests.patch b/pkgs/development/libraries/gstreamer/rs/ignore-tests.patch
index 63c053f9a066..eba181dea713 100644
--- a/pkgs/development/libraries/gstreamer/rs/ignore-tests.patch
+++ b/pkgs/development/libraries/gstreamer/rs/ignore-tests.patch
@@ -1,40 +1,14 @@
-diff --git a/mux/mp4/tests/tests.rs b/mux/mp4/tests/tests.rs
-index 52b91f59..c5875554 100644
---- a/mux/mp4/tests/tests.rs
-+++ b/mux/mp4/tests/tests.rs
-@@ -1339,6 +1339,7 @@ fn test_taic_encode_cannot_sync(video_enc: &str) {
-     );
- }
- 
-+#[ignore = "Unknown failure"]
- #[test]
- fn test_taic_x264() {
-     init();
-@@ -1359,6 +1360,7 @@ fn test_taic_stai_x264_not_enabled() {
-     test_taic_stai_encode("x264enc", false);
- }
- 
-+#[ignore = "Unknown failure"]
- #[test]
- fn test_taic_x264_no_sync() {
-     init();
-diff --git a/utils/uriplaylistbin/tests/uriplaylistbin.rs b/utils/uriplaylistbin/tests/uriplaylistbin.rs
-index 3489eaa8..569635d6 100644
 --- a/utils/uriplaylistbin/tests/uriplaylistbin.rs
 +++ b/utils/uriplaylistbin/tests/uriplaylistbin.rs
-@@ -388,6 +388,7 @@ fn multi_audio() {
-     assert_eq!(current_uri_index, 2);
+@@ -391,4 +391,5 @@
  }
  
 +#[ignore = "Unknown failure"]
  #[test]
  fn multi_audio_video() {
-     let (_events, current_iteration, current_uri_index, eos) = test(
-@@ -403,6 +404,7 @@ fn multi_audio_video() {
-     assert_eq!(current_uri_index, 1);
+@@ -406,4 +407,5 @@
  }
  
 +#[ignore = "Unknown failure"]
  #[test]
  fn iterations() {
-     let (_events, current_iteration, current_uri_index, eos) = test(
