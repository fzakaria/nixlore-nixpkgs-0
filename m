From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_9: fix darwin-sandbox detection inside a sandbox
Date: Wed, 09 Dec 2026 02:21:10 +0000
Message-ID: <599663.c7538061624@nixpkgs.nixlore.dev>
In-Reply-To: <599663@nixpkgs.nixlore.dev>
References: <599663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599663#issuecomment-7538061624
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599663`
Commit: `4ef4dc3b5e52f1b61bbe6b9c12a4f820b46ad2e1`

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- bant
- verible

  ✅ 1 package built:

- bazel_9

---

bant
<pre>//bant/frontend:scanner_test                                          NO STATUS
//bant/frontend:substitute-copy_test                                  NO STATUS
//bant/tool:canon-targets_test                                        NO STATUS
//bant/tool:dwyu_test                                                 NO STATUS
//bant/tool:preprocess-utils_test                                     NO STATUS
//bant/util:arena-container_test                                      NO STATUS
//bant/util:arena_test                                                NO STATUS
//bant/util:disjoint-range-map_test                                   NO STATUS
//bant/util:file-utils_test                                           NO STATUS
//bant/util:filesystem_test                                           NO STATUS
//bant/util:glob-match-builder_test                                   NO STATUS
//bant/util:grep-highlighter_test                                     NO STATUS
//bant/util:hyperlink-builder_test                                    NO STATUS
//bant/util:table-printer_test                                        NO STATUS
//bant/util:text-template_test                                        NO STATUS
//bant/util:thread-pool_test                                          NO STATUS
//bant/util:text-decorator_test                                 FAILED TO BUILD

Executed 0 out of 26 tests: 1 fails to build and 25 were skipped.
</pre>

verible
<pre>//verible/verilog/tools/lint:void-cast-allrules_test                  NO STATUS
//verible/verilog/tools/lint:void-cast-defaultrules_test              NO STATUS
//verible/verilog/tools/lint:void-cast-minusrule_test                 NO STATUS
//verible/verilog/tools/lint:void-cast-onerule_test                   NO STATUS
//verible/verilog/tools/lint:void-cast-syntax_test                    NO STATUS
//verible/verilog/tools/ls:autoexpand_test                            NO STATUS
//verible/verilog/tools/ls:lsp-parse-buffer_test                      NO STATUS
//verible/verilog/tools/ls:symbol-table-handler_test                  NO STATUS
//verible/verilog/tools/ls:verible-verilog-ls_test                    NO STATUS
//verible/verilog/tools/ls:verilog-language-server_test               NO STATUS
//verible/verilog/tools/obfuscator:obfuscate_test                     NO STATUS
//verible/verilog/tools/preprocessor:verilog-preprocessor_test        NO STATUS
//verible/verilog/tools/project:project-tool_test                     NO STATUS
//verible/verilog/tools/syntax:verilog-syntax_test                    NO STATUS
//verible/verilog/transform:obfuscate_test                            NO STATUS
//verible/verilog/transform:strip-comments_test                       NO STATUS
//verible/verilog/tools/lint:verilog-syntax-lexer-fail_test     FAILED TO BUILD

Executed 1 out of 616 tests: 1 fails to build and 615 were skipped.
</pre>

Built with `--option sandbox false`.
