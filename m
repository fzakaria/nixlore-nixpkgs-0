From: "fusion44" <fusion44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goose-cli: 1.6.0 -> 1.11.0
Date: Thu, 16 Oct 2025 13:49:15 +0000
Message-ID: <451624.c3410984947@nixpkgs.nixlore.dev>
In-Reply-To: <451624@nixpkgs.nixlore.dev>
References: <451624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451624#issuecomment-3410984947
X-GitHub-Login: fusion44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`1.10.2` has some auto generated new tests that result in names like:
```
    "--skip=test_replayed_session::vec_cargo_run_quiet_p_goose_server_bin_goosed_mcp_developer_vec_calltoolrequestparam_name_text_editor_into_arguments_some_object_command_view_path_goose_crates_goose_tests_tmp_goose_txt_calltoolrequestparam_name_text_editor_into_arguments_some_object_command_str_replace_path_goose_crates_goose_tests_tmp_goose_txt_old_str_goose_new_str_goose_modified_by_test_calltoolrequestparam_name_shell_into_arguments_some_object_command_cat_goose_crates_goose_tests_tmp_goose_txt_calltoolrequestparam_name_text_editor_into_arguments_some_object_command_str_replace_path_goose_crates_goose_tests_tmp_goose_txt_old_str_goose_modified_by_test_new_str_goose_calltoolrequestparam_name_list_windows_into_arguments_some_object_vec_expects"
```

Should I maybe patch out the whole file in the patch phase so we don't clutter the skip section in the script as much? 

Edit - please don't merge yet. 1.10.2 contains a bug that should be fixed in next version:
https://github.com/block/goose/pull/5202
