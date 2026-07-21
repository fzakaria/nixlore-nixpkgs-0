From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: emacs.pkgs.ada-mode
Date: Tue, 21 Jul 2026 13:17:17 +0000
Message-ID: <544219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544219
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

```
nix build github:NixOS/nixpkgs/241313f4e8e508cb9b13278c2b0fa25b9ca27163#emacs.pkgs.ada-mode -L
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
emacs-ada-mode> structuredAttrs is enabled
emacs-ada-mode> Running phase: unpackPhase
emacs-ada-mode> unpacking source archive /nix/store/i1aiqa5kpnmc3zzf6dg219gy20gggmim-ada-mode-8.1.0.tar
emacs-ada-mode> unpacking source archive /nix/store/i3m402p35y38chjkbjy4bmdmwa330r38-wisi-4.3.2.tar
emacs-ada-mode> source root is ada-mode-8.1.0
emacs-ada-mode> setting SOURCE_DATE_EPOCH to timestamp 1711875812 of file "ada-mode-8.1.0/dir"
emacs-ada-mode> Running phase: patchPhase
emacs-ada-mode> Running phase: updateAutotoolsGnuConfigScriptsPhase
emacs-ada-mode> Running phase: configurePhase
emacs-ada-mode> no configure script, doing nothing
emacs-ada-mode> Running phase: buildPhase
emacs-ada-mode> alr: not found
emacs-ada-mode> gprbuild is /nix/store/qrsxa3kd0cfh0alpqghniv645l14nklc-gprbuild-25.0.0/bin/gprbuild
emacs-ada-mode> building ada-mode executables via gnat compiler
emacs-ada-mode> gnatprep  -DELPA=yes ../wisi-4.3.2/wisi.gpr.gp ../wisi-4.3.2/wisi.gpr
emacs-ada-mode> Setup
emacs-ada-mode>    [mkdir]        object directory for project Wisi
emacs-ada-mode>    [mkdir]        object directory for project Ada_Mode_Wisi_Parse
emacs-ada-mode>    [mkdir]        exec directory for project Ada_Mode_Wisi_Parse
emacs-ada-mode> Compile
emacs-ada-mode>    [Ada]          wisitoken-bnf-generate.adb
emacs-ada-mode>    [C]            wisitoken_grammar_re2c.c
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          wisitoken.adb
emacs-ada-mode>    [Ada]          wisitoken-bnf.adb
emacs-ada-mode>    [Ada]          wisitoken-bnf-generate_utils.adb
emacs-ada-mode>    [Ada]          wisitoken-bnf-output_ada.adb
emacs-ada-mode>    [Ada]          wisitoken-bnf-output_ada_common.adb
emacs-ada-mode>    [Ada]          wisitoken-bnf-output_ada_emacs.adb
emacs-ada-mode>    [Ada]          wisitoken-bnf-output_elisp_common.adb
emacs-ada-mode>    [Ada]          wisitoken-generate.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          wisitoken-generate-lr.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          wisitoken-generate-lr-lalr_generate.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          wisitoken-generate-lr-lr1_generate.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          wisitoken-generate-packrat.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          wisitoken-generate-tree_sitter.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          wisitoken-parse.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          wisitoken-parse-lr.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          wisitoken-parse-lr-parser_no_recover.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          wisitoken-productions.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          wisitoken-syntax_trees.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          wisitoken-text_io_trace.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          wisitoken_grammar_editing.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          wisitoken_grammar_main.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          wisitoken_grammar_runtime.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          wisitoken-bnf-generate_packrat.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          wisitoken-wisi_ada.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          wisitoken-generate-lr1_items.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-gen_definite_doubly_linked_lists_sorted.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          wisitoken-bnf-generate_grammar.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          wisitoken-bnf-utils.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-gen_unbounded_definite_red_black_trees.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-gen_unbounded_definite_vectors.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-gen_unbounded_definite_vectors-gen_image_aux.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-gen_unbounded_definite_vectors_sorted.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-unix_text_io.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          wisitoken-lexer.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          wisitoken-parse-lr-parser_lists.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-gen_unbounded_definite_vectors-gen_image.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-gen_bounded_definite_vectors.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-gen_bounded_definite_vectors-gen_image_aux.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-gen_bounded_definite_vectors-gen_refs.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-gen_definite_doubly_linked_lists.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-gen_definite_doubly_linked_lists-gen_image.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-gen_indefinite_doubly_linked_lists-gen_image_aux.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          wisitoken-in_parse_actions.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-gen_indefinite_doubly_linked_lists.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-gen_trimmed_image.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-gen_unbounded_definite_queues.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          wisitoken-syntax_trees-lr_utils.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          wisitoken_grammar_actions.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-ada_containers-gen_doubly_linked_lists_image.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-gen_graphs.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-gen_unbounded_definite_stacks.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-ada_containers.ads
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-gen_bounded_definite_queues.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-gen_array_image.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-gen_bounded_definite_doubly_linked_lists.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-gen_bounded_definite_doubly_linked_lists-gen_image_aux.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-gen_bounded_definite_stacks-gen_image_aux.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-gen_unbounded_definite_min_heaps_fibonacci.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          long_float_elementary_functions.ads
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-gen_bounded_definite_stacks.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          wisitoken-lexer-re2c.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          wisitoken_grammar_re2c_c.ads
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-generic_decimal_image.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-gen_unconstrained_array_image_aux.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-gen_definite_doubly_linked_lists-gen_image_aux.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-gen_unbounded_definite_hash_tables.adb
emacs-ada-mode>    [Ada]          sal-gen_unbounded_definite_vectors-gen_comparable.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          sal-gen_definite_doubly_linked_lists_ref_count.adb
emacs-ada-mode>    [Ada]          sal-gen_unbounded_sparse_ordered_sets.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode> Bind
emacs-ada-mode>    [gprbind]      wisitoken-bnf-generate.bexch
emacs-ada-mode>    [Ada]          wisitoken-bnf-generate.ali
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode> Link
emacs-ada-mode>    [archive]      libwisi.a
emacs-ada-mode>    [index]        libwisi.a
emacs-ada-mode>    [link]         wisitoken-bnf-generate.adb
emacs-ada-mode> generate Ada LR1 parse table
emacs-ada-mode> Compile
emacs-ada-mode>    [Ada]          ada_mode_wisi_lalr_parse.ads
emacs-ada-mode>    [Ada]          ada_mode_wisi_lr1_parse.ads
emacs-ada-mode>    [Ada]          run_ada_lalr_parse.ads
emacs-ada-mode>    [Ada]          run_ada_lr1_parse.ads
emacs-ada-mode>    [C]            ada_annex_p_re2c.c
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          ada_annex_p_process_lalr_main.adb
emacs-ada-mode>    [Ada]          gen_run_wisi_lr_parse.adb
emacs-ada-mode>    [Ada]          run_wisi_common_parse.adb
emacs-ada-mode>    [Ada]          wisi.adb
emacs-ada-mode>    [Ada]          wisi-ada.adb
emacs-ada-mode>    [Ada]          wisitoken-parse-lr-mckenzie_recover.adb
emacs-ada-mode>    [Ada]          wisitoken-parse-lr-mckenzie_recover-ada.adb
emacs-ada-mode>    [Ada]          wisitoken-parse-lr-parser.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          emacs_wisi_common_parse.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          gen_emacs_wisi_lr_parse.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode>    [Ada]          ada_annex_p_process_lr1_main.adb
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode> wisi.adb:1031:19: error: ambiguous left-hand side in assignment
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode> wisi.adb:1031:19: error: ambiguous left-hand side in assignment
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode> gnat1: warning: '-fstack-check=' and '-fstack-clash-protection' are mutually exclusive; disabling '-fstack-check='
emacs-ada-mode> 
emacs-ada-mode>    compilation of wisi.adb failed
emacs-ada-mode>    compilation of wisi-ada.adb failed
emacs-ada-mode> 
emacs-ada-mode> gprbuild: *** compilation phase failed
```

### Additional context

Upstream is looking for maintainers: https://savannah.nongnu.org/news/?id=10538

### System metadata

dummy value

### Notify maintainers

@sternenseemann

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
GitHub: https://github.com/NixOS/nixpkgs/issues/544219
