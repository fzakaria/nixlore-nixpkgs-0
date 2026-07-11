From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-gyp: 13.0.0 -> 13.0.1
Date: Sat, 11 Jul 2026 03:17:30 +0000
Message-ID: <540272.c4942013413@nixpkgs.nixlore.dev>
In-Reply-To: <540272@nixpkgs.nixlore.dev>
References: <540272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540272#issuecomment-4942013413
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540272`
Commit: `73acc2f7a1bcf458490f8df35ac1058690c2c876`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- karakeep

  :x: 1 package failed to build:

- paperless-ngx

  :white_check_mark: 23 packages built:

- anytype
- balena-cli
- cdxgen
- code-server
- dep-scan
- devcontainer
- documenso
- github-desktop
- immich
- librechat
- marktext
- n8n
- node-gyp
- nodehun
- overseerr
- paisa
- papra
- rocketchat-desktop
- sharedown
- signal-desktop
- t3code
- vscode-js-debug
- zipline

---

paperless-ngx
<pre>34.48s call     src/paperless_tesseract/tests/test_parser.py::TestParser::test_multi_page_tiff_alpha
30.08s call     src/documents/tests/test_migration_workflows.py::TestMigrateWorkflow::test_users_with_add_documents_get_add_and_workflow_templates_get_migrated
29.83s call     src/documents/tests/test_migration_workflows.py::TestReverseMigrateWorkflow::test_remove_workflow_permissions_and_migrate_workflows_to_consumption_templates
29.82s call     src/paperless_tesseract/tests/test_parser.py::TestParser::test_rotate
29.65s call     src/documents/tests/test_migration_document_pages_count.py::TestMigrateDocumentPageCountBackwards::test_remove_number_of_pages_to_page_count
23.80s call     src/documents/tests/test_migration_custom_field_selects.py::TestMigrationCustomFieldSelectsReverse::test_migrate_new_to_old_select_fields
23.77s call     src/paperless_tesseract/tests/test_parser.py::TestParser::test_with_form_force
23.42s call     src/documents/tests/test_migration_document_pages_count.py::TestMigrateDocumentPageCount::testDocumentPageCountMigrated
21.57s call     src/documents/tests/test_migration_storage_path_template.py::TestMigrateStoragePathToTemplate::test_migrate_old_to_new_storage_path
20.07s call     src/documents/tests/test_barcodes.py::TestBarcodeZxing::test_separate_pages_by_asn_barcodes_and_patcht
19.69s call     src/paperless_tesseract/tests/test_parser.py::TestParser::test_with_form_error
19.45s call     src/documents/tests/test_migration_custom_field_selects.py::TestMigrateCustomFieldSelects::test_migrate_old_to_new_select_fields
16.70s call     src/paperless_tesseract/tests/test_parser.py::TestParser::test_with_form_error_notext
16.63s call     src/documents/tests/test_migration_created.py::TestMigrateDocumentCreated::testDocumentCreatedMigrated
15.64s call     src/paperless_tesseract/tests/test_parser.py::TestParser::test_single_page_mixed
13.25s call     src/documents/tests/test_barcodes.py::TestAsnBarcodesZxing::test_scan_file_for_qrcode_with_upscale
13.08s call     src/documents/tests/test_api_status.py::TestSystemStatus::test_system_status_container_detection
=========================== short test summary info ============================
FAILED src/documents/tests/test_management_consumer.py::TestConsumerRecursivePolling::test_consume_file - AssertionError: Expected &#x27;delay&#x27; to have been called once. Called 0 times.
1 failed, 1447 passed, 15 skipped, 81 warnings, 64 subtests passed in 1340.44s (0:22:20)</pre>
