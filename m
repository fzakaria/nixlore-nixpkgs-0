From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aider-chat: disable network tests
Date: Fri, 13 Nov 2026 10:21:02 +0000
Message-ID: <587598.patch.32338299659b@nixpkgs.nixlore.dev>
In-Reply-To: <587598@nixpkgs.nixlore.dev>
References: <587598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587598/commits/32338299659b8fd9885a17ad8fa6f1e507ed8d6a
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/aider-chat/package.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
index 083112a94d47..5303873e0d5f 100644
--- a/pkgs/by-name/ai/aider-chat/package.nix
+++ b/pkgs/by-name/ai/aider-chat/package.nix
@@ -194,6 +194,30 @@ let
       "test_cmd_read_only_with_image_file"
       "test_cmd_tokens_output"
       "test_max_context_tokens"
+      "test_choose_fence"
+      "test_gpt_edit_to_dirty_file"
+      "test_gpt_edit_to_existing_file_not_in_repo"
+      "test_keyboard_interrupt_handling"
+      "test_message_sanity_after_partial_response"
+      "test_new_file_edit_one_commit"
+      "test_only_commit_gpt_edited_file"
+      "test_run_with_file_deletion"
+      "test_run_with_file_unicode_error"
+      "test_run_with_file_utf_unicode_error"
+      "test_suggest_shell_commands"
+      "test_token_limit_error_handling"
+      "test_create_new_file_with_other_file_in_chat"
+      "test_full_edit"
+      "test_full_edit_dry_run"
+      "test_litellm_exceptions_load"
+      "test_exceptions_tuple"
+      "test_get_ex_info"
+      "test_rate_limit_error"
+      "test_context_window_error"
+      "test_openrouter_error"
+      "test_basic_scripting"
+      "test_litellm_exceptions"
+      "test_simple_send_attribute_error"
       # FileNotFoundError
       "test_get_commit_message"
       # Expected 'launch_gui' to have been called once
