From: "fdeitylink" <fdeitylink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mailutils (aarch64-darwin)
Date: Sun, 02 Aug 2026 20:41:04 +0000
Message-ID: <548559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548559
X-GitHub-Login: fdeitylink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix build 'nixpkgs/nixpkgs-unstable#mailutils'`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/340283408

### Relevant log output

```console
Undefined symbols for architecture arm64:
  "_mu_body_get_streamref", referenced from:
      _sieve_pipe in pipe.o
  "_mu_command_stream_create", referenced from:
      _sieve_pipe in pipe.o
  "_mu_envelope_aget_date", referenced from:
      _sieve_pipe in pipe.o
  "_mu_envelope_aget_sender", referenced from:
      _sieve_pipe in pipe.o
  "_mu_header_get_streamref", referenced from:
      _sieve_pipe in pipe.o
  "_mu_message_get_body", referenced from:
      _sieve_pipe in pipe.o
  "_mu_message_get_envelope", referenced from:
      _sieve_pipe in pipe.o
  "_mu_message_get_header", referenced from:
      _sieve_pipe in pipe.o
  "_mu_stream_close", referenced from:
      _sieve_pipe in pipe.o
  "_mu_stream_copy", referenced from:
      _sieve_pipe in pipe.o
  "_mu_stream_destroy", referenced from:
      _sieve_pipe in pipe.o
  "_mu_stream_ioctl", referenced from:
      _sieve_pipe in pipe.o
  "_mu_stream_write", referenced from:
      _sieve_pipe in pipe.o
  "_mu_strerror", referenced from:
      _sieve_pipe inUndefined symbols for architecture arm64:
  "_mu_address_contains_email", referenced from:
      _sieve_action_vacation in vacation.o
      __compare in vacation.o
  "_mu_address_create", referenced from:
      _sieve_action_vacation in vacation.o
      _vacation_reply in vacation.o
  "_mu_address_destroy", referenced from:
      _sieve_action_vacation in vacation.o
      _vacation_reply in vacation.o
  "_mu_asprintf", referenced from:
      _sieve_action_vacation in vacation.o
  "_mu_assoc_property_init", referenced from:
      _sieve_action_vacation in vacation.o
  "_mu_body_get_streamref", referenced from:
      _build_mime in vacation.o
  "_mu_c_strcasecmp", referenced from:
      _sieve_action_vacation in vacation.o
  "_mu_c_tab", referenced from:
      _add_header in vacation.o
  "_mu_file_stream_create", referenced from:
      _sieve_action_vacation in vacation.o
  "_mu_filter_create", referenced from:
      _build_mime in vacation.o
  "_mu_get_user_email", referenced from:
      _sieve_action_vacation in vacation.o
  "_mu_header_aget_value_unfold_n", referenced from:
      _vacation_reply in vacation.o
  "_mu_header_append", referenced from:
      _add_header in vacation.o
  "_mu_header_create", referenced from:
      _build_mime in vacation.o
  "_mu_header_set_value", referenced from:
      _vacation_reply in vacation.o
  "_mu_header_sget_value_n", referenced from:
      _sieve_action_vacation in vacation.o
  "_mu_locker_create_ext", referenced from:
      _sieve_action_vacation in vacation.o
  "_mu_locker_destroy", referenced from:
      _sieve_action_vacation in vacation.o
  "_mu_locker_lock", referenced from:
      _sieve_action_vacation in vacation.o
  "_mu_locker_unlock", referenced from:
      _sieve_action_vacation in vacation.o
  "_mu_mailer_send_message", referenced from:
      _vacation_reply in vacation.o
  "_mu_mapfile_stream_create", referenced from:
      _vacation_reply in vacation.o
  "_mu_memory_stream_create", referenced from:
      _vacation_reply in vacation.o
  "_mu_message_create", referenced from:
      _build_mime in vacation.o
  "_mu_message_destroy", referenced from:
      _build_mime in vacation.o
  "_mu_message_get_body", referenced from:
      _build_mime in vacation.o
  "_mu_message_get_header", referenced from:
      _sieve_action_vacation in vacation.o
      _vacation_reply in vacation.o
  "_mu_message_set_header", referenced from:
      _build_mime in vacation.o
  "_mu_message_unref", referenced from:
      _vacation_reply in vacation.o
      _build_mime in vacation.o
  "_mu_mime_add_part", referenced from:
      _build_mime in vacation.o
  "_mu_mime_create", referenced from:
      _build_mime in vacation.o
  "_mu_mime_destroy", referenced from:
      _vacation_reply in vacation.o
      _build_mime in vacation.o
  "_mu_mime_get_message", referenced from:
      _vacation_reply in vacation.o
  "_mu_property_create_init", referenced from:
      _sieve_action_vacation in vacation.o
  "_mu_property_destroy", referenced from:
      _sieve_action_vacation in vacation.o
  "_mu_property_save", referenced from:
      _sieve_action_vacation in vacation.o
  "_mu_property_set_value", referenced from:
      _sieve_action_vacation in vacation.o
  "_mu_property_sget_value", referenced from:
      _sieve_action_vacation in vacation.o
  "_mu_quotename_n", referenced from:
      _regex_comparator in vacation.o
      _add_header in vacation.o
  "_mu_rfc2047_decode", referenced from:
      _vacation_reply in vacation.o
  "_mu_rfc2047_encode", referenced from:
      _vacation_reply in vacation.o
  "_mu_rfc2822_in_reply_to", referenced from:
      _vacation_reply in vacation.o
  "_mu_rfc2822_references", referenced from:
      _vacation_reply in vacation.o
  "_mu_static_memory_stream_create", referenced from:
      _build_mime in vacation.o
  "_mu_stream_copy", referenced from:
      _vacation_reply in vacation.o
      _build_mime in vacation.o
  "_mu_stream_destroy", referenced from:
      _build_mime in vacation.o
  "_mu_stream_ioctl", referenced from:
      _vacation_reply in vacation.o
  "_mu_stream_to_message", referenced from:
      _vacation_reply in vacation.o
  "_mu_stream_unref", referenced from:
      _vacation_reply in vacation.o
      _build_mime in vacation.o
  "_mu_stream_write", referenced from:
      _vacation_reply in vacation.o
  "_mu_strerror", referenced from:
      _sieve_action_vacation in vacation.o
      _vacation_reply in vacation.o
      _build_mime in vacation.o
      _add_header in vacation.o
  "_mu_tilde_expansion", referenced from:
      _sieve_action_vacation in vacation.o
  "_mu_unre_set_regex", referenced from:
      _vacation_reply in vacation.o
  "_mu_unre_subject", referenced from:
      _vacation_reply in vacation.o
ld: symbol(s) not found for architecture arm64
 pipe.o
ld: symbol(s) not found for architecture arm64
Undefined symbols for architecture arm64:
  "_mu_attribute_is_deleted", referenced from:
      _moderator_action in moderator.o
  "_mu_attribute_set_deleted", referenced from:
      _moderator_action in moderator.o
  "_mu_attribute_unset_deleted", referenced from:
      _moderator_action in moderator.o
  "_mu_body_get_streamref", referenced from:
      _moderator_message_get_part in moderator.o
  "_mu_header_set_value", referenced from:
      _moderator_action in moderator.o
      _copy_header in moderator.o
  "_mu_header_sget_value_n", referenced from:
      _moderator_message_get_part in moderator.o
      _moderator_action in moderator.o
      _copy_header in moderator.o
  "_mu_mailer_close", referenced from:
      _moderator_action in moderator.o
  "_mu_mailer_open", referenced from:
      _moderator_action in moderator.o
  "_mu_mailer_send_message", referenced from:
      _moderator_action in moderator.o
  "_mu_message_create", referenced from:
      _moderator_action in moderator.o
  "_mu_message_destroy", referenced from:
      _moderator_action in moderator.o
  "_mu_message_get_attribute", referenced from:
      _moderator_action in moderator.o
  "_mu_message_get_body", referenced from:
      _moderator_message_get_part in moderator.o
  "_mu_message_get_header", referenced from:
      _moderator_message_get_part in moderator.o
      _moderator_action in moderator.o
  "_mu_message_get_num_parts", referenced from:
      _moderator_action in moderator.o
  "_mu_message_get_part", referenced from:
      _moderator_message_get_part in moderator.o
  "_mu_message_is_multipart", referenced from:
      _moderator_action in moderator.o
  "_mu_message_unref", referenced from:
      _moderator_action in moderator.o
  "_mu_quotename_n", referenced from:
      _moderator_action in moderator.o
  "_mu_stream_destroy", referenced from:
      _moderator_message_get_part in moderator.o
  "_mu_stream_to_message", referenced from:
      _moderator_message_get_part in moderator.o
  "_mu_strerror", referenced from:
      _moderator_message_get_part in moderator.o
      _moderator_action in moderator.o
      _copy_header in moderator.o
ld: symbol(s) not found for architecture arm64
Undefined symbols for architecture arm64:
  "_mu_auth_data_free", referenced from:
      _spamd_test in spamd.o
  "_mu_c_strcasecmp", referenced from:
      _spamd_test in spamd.o
  "_mu_c_tab", referenced from:
      _spamd_test in spamd.o
  "_mu_dbgstream_create", referenced from:
      _spamd_test in spamd.o
  "_mu_debug_category_level", referenced from:
      _spamd_test in spamd.o
      _spamd_send_message in spamd.o
  "_mu_error", referenced from:
      _spamd_test in spamd.o
  "_mu_filter_create", referenced from:
      _spamd_send_message in spamd.o
  "_mu_get_auth_by_uid", referenced from:
      _spamd_test in spamd.o
  "_mu_header_append", referenced from:
      _spamd_test in spamd.o
  "_mu_message_get_header", referenced from:
      _spamd_test in spamd.o
  "_mu_message_get_streamref", referenced from:
      _spamd_send_message in spamd.o
  "_mu_nullstream_create", referenced from:
      _spamd_test in spamd.o
  "_mu_rtrim_class", referenced from:
      _spamd_read_line in spamd.o
  "_mu_socket_stream_create", referenced from:
Undefined symbols for architecture arm64:
  "_mu_header_append", referenced from:
      _sieve_addheader in editheader.o
  "_mu_header_get_iterator", referenced from:
      _sieve_deleteheader in editheader.o
  "_mu_header_prepend", referenced from:
      _sieve_addheader in editheader.o
  "_mu_iterator_ctl", referenced from:
      _sieve_deleteheader in editheader.o
  "_mu_iterator_current_kv", referenced from:
      _sieve_deleteheader in editheader.o
      _spamd_test in spamd.o
  "_mu_iterator_destroy", referenced from:
      _sieve_deleteheader in editheader.o
  "_mu_str_skip_class", referenced from:
  "_mu_iterator_first", referenced from:
      _spamd_test in spamd.o
      _sieve_deleteheader in editheader.o
  "_mu_stream_close", referenced from:
  "_mu_iterator_is_done", referenced from:
      _spamd_abort in spamd.o
      _sieve_deleteheader in editheader.o
      _spamd_test in spamd.o
  "_mu_iterator_next", referenced from:
      _spamd_read_line in spamd.o
      _sieve_deleteheader in editheader.o
  "_mu_stream_copy", referenced from:
  "_mu_message_get_header", referenced from:
      _spamd_test in spamd.o
      _sieve_addheader in editheader.o
      _sieve_deleteheader in editheader.o
  "_mu_strerror", referenced from:
      _sieve_addheader in editheader.o
      _sieve_deleteheader in editheader.o
      _spamd_send_message in spamd.o
  "_mu_stream_destroy", referenced from:
      _spamd_abort in spamd.o
      _spamd_test in spamd.o
      _spamd_send_message in spamd.o
      _spamd_read_line in spamd.o
  "_mu_stream_ioctl", referenced from:
      _spamd_test in spamd.o
      _spamd_send_message in spamd.o
  "_mu_stream_set_buffer", referenced from:
      _spamd_test in spamd.o
ld: symbol(s) not found for architecture arm64
  "_mu_stream_set_stat", referenced from:
      _spamd_test in spamd.o
  "_mu_stream_shutdown", referenced from:
      _spamd_test in spamd.o
  "_mu_stream_timed_getdelim", referenced from:
      _spamd_read_line in spamd.o
  "_mu_stream_unref", referenced from:
      _spamd_test in spamd.o
  "_mu_stream_writeline", referenced from:
      _spamd_send_command in spamd.o
  "_mu_strerror", referenced from:
      _spamd_test in spamd.o
      _spamd_read_line in spamd.o
  "_mu_tcp_stream_create", referenced from:
      _spamd_test in spamd.o
  "_mu_xscript_stream_create", referenced from:
      _spamd_test in spamd.o
ld: symbol(s) not found for architecture arm64
Undefined symbols for architecture arm64:
  "_mu_header_aget_value_n", referenced from:
      _timestamp_test in timestamp.o
  "_mu_message_get_header", referenced from:
      _timestamp_test in timestamp.o
  "_mu_parse_date", referenced from:
      _timestamp_test in timestamp.o
  "_mu_strerror", referenced from:
      _timestamp_test in timestamp.o
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
clang: error: linker command failed with exit code 1 (use -v to see invocation)
clang: error: linker command failed with exit code 1 (use -v to see invocation)
clang: error: linker command failed with exit code 1 (use -v to see invocation)
Undefined symbols for architecture arm64:
  "_mu_argcv_free", referenced from:
      _list_test in list.o
      _list_retrieve_header in list.o
  "_mu_c_strcasecmp", referenced from:
      _list_retrieve_header in list.o
  "_mu_error", referenced from:
      _list_retrieve_header in list.o
  "_mu_header_sget_field_name", referenced from:
      _list_retrieve_header in list.o
  "_mu_header_sget_field_value", referenced from:
      _list_retrieve_header in list.o
  "_mu_message_get_header", referenced from:
      _list_test in list.o
  "_mu_quotename_n", referenced from:
      _list_retrieve_header in list.o
  "_mu_wordsplit", referenced from:
      _list_retrieve_header in list.o
  "_mu_wordsplit_free", referenced from:
      _list_retrieve_header in list.o
  "_mu_wordsplit_get_words", referenced from:
      _list_retrieve_header in list.o
  "_mu_wordsplit_strerror", referenced from:
      _list_retrieve_headerclang: error: linker command failed with exit code 1 (use -v to see invocation)
 in list.o
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[4]: *** [Makefile:1276: pipe.la] Error 1
make[4]: *** Waiting for unfinished jobs....
make[4]: *** [Makefile:1273: moderator.la] Error 1
make[4]: *** [Makefile:1288: vacation.la] Error 1
make[4]: *** [Makefile:1267: editheader.la] Error 1
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[4]: *** [Makefile:1279: spamd.la] Error 1
make[4]: *** [Makefile:1282: timestamp.la] Error 1
make[4]: *** [Makefile:1270: list.la] Error 1
Undefined symbols for architecture arm64:
  "_mu_assoc_create", referenced from:
      _sieve_test_uidnew in uidnew.o
  "_mu_assoc_destroy", referenced from:
      _dbtab_close in uidnew.o
  "_mu_assoc_foreach", referenced from:
      _dbtab_close in uidnew.o
  "_mu_assoc_install_ref2", referenced from:
      _sieve_test_uidnew in uidnew.o
  "_mu_diag_funcall", referenced from:
      _sieve_test_uidnew in uidnew.o
      _tempdb in uidnew.o
  "_mu_fd_stream_create", referenced from:
      _tempdb in uidnew.o
  "_mu_file_stream_create", referenced from:
      _tempdb in uidnew.o
  "_mu_mailbox_get_url", referenced from:
      _sieve_test_uidnew in uidnew.o
  "_mu_mailbox_uidvalidity", referenced from:
      _sieve_test_uidnew in uidnew.o
  "_mu_message_get_uid", referenced from:
      _sieve_test_uidnew in uidnew.o
  "_mu_stream_copy", referenced from:
      _tempdb in uidnew.o
  "_mu_stream_destroy", referenced from:
      _tempdb in uidnew.o
  "_mu_strerror", referenced from:
      _sieve_test_uidnew in uidnew.o
      _tempdb in uidnew.o
  "_mu_tempfile", referenced from:
      _tempdb in uidnew.o
  "_mu_url_create_hint", referenced from:
      _sieve_test_uidnew in uidnew.o
  "_mu_url_create_null", referenced from:
      _sieve_test_uidnew in uidnew.o
  "_mu_url_destroy", referenced from:
      _sieve_test_uidnew in uidnew.o
  "_mu_url_set_path", referenced from:
      _tempdb in uidnew.o
  "_mu_url_set_scheme", referenced from:
      _sieve_test_uidnew in uidnew.o
  "_mu_url_sget_path", referenced from:
      _tempdb in uidnew.o
  "_mu_url_to_string", referenced from:
      _sieve_test_uidnew in uidnew.o
      _tempdb in uidnew.o
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[4]: *** [Makefile:1285: uidnew.la] Error 1
make[4]: Leaving directory '/nix/var/nix/builds/nix-62117-4092344178/mailutils-3.21/libmu_sieve/extensions'
make[3]: *** [Makefile:1447: all-recursive] Error 1
make[3]: Leaving directory '/nix/var/nix/builds/nix-62117-4092344178/mailutils-3.21/libmu_sieve'
make[2]: *** [Makefile:1264: all] Error 2
make[2]: Leaving directory '/nix/var/nix/builds/nix-62117-4092344178/mailutils-3.21/libmu_sieve'
make[1]: *** [Makefile:1371: all-recursive] Error 1
make[1]: Leaving directory '/nix/var/nix/builds/nix-62117-4092344178/mailutils-3.21'
make: *** [Makefile:1255: all] Error 2
```

### Additional context

This is also blocks building Emacs. It may be related to #548457.

### System metadata

- system: `"aarch64-darwin"`
- host os: `Darwin 25.5.0, macOS 26.5.2`
- multi-user?: `yes`
- sandbox: `no`
- version: `nix-env (Nix) 2.34.8`
- channels(root): `""`
- nixpkgs: `/nix/store/rd48ndrz172kxrfaz90yc2qyxsxl9ajx-source`

### Notify maintainers

None listed

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/548559
