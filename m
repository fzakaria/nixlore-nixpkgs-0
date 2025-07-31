From: "kressnerd" <kressnerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vscode-extensions.rooveterinaryinc.roo-cline: 3.23.16 -> 3.25.4
Date: Thu, 31 Jul 2025 20:42:23 +0000
Message-ID: <429950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429950
X-GitHub-Login: kressnerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Roo Code version bump to 3.25.4

Release Notes from https://github.com/RooCodeInc/Roo-Code/releases

[Release v3.25.4](https://github.com/RooCodeInc/Roo-Code/releases/tag/v3.25.4) [Latest](https://github.com/RooCodeInc/Roo-Code/releases/latest)
[3.25.4] - 2025-07-30

    feat: add SambaNova provider integration (https://github.com/RooCodeInc/Roo-Code/issues/6077 by @snova-jorgep, PR by @snova-jorgep)
    feat: add Doubao provider integration (thanks @AntiMoron!)
    feat: set horizon-alpha model max tokens to 32k for OpenRouter (thanks @app/roomote!)
    feat: add zai-org/GLM-4.5-FP8 model to Chutes AI provider (https://github.com/RooCodeInc/Roo-Code/issues/6440 by @leakless21, PR by @app/roomote)
    feat: add symlink support for AGENTS.md file loading (thanks @app/roomote!)
    feat: optionally add task history context to prompt enhancement (thanks @liwilliam2021!)
    fix: remove misleading task resumption message (https://github.com/RooCodeInc/Roo-Code/issues/5850 by @KJ7LNW, PR by @KJ7LNW)
    feat: add pattern to support Databricks /invocations endpoints (thanks @adambrand!)
    fix: resolve navigator global error by updating mammoth and bluebird dependencies (https://github.com/RooCodeInc/Roo-Code/issues/6356 by @hishtadlut, PR by @app/roomote)
    feat: enhance token counting by extracting text from messages using VSCode LM API (https://github.com/RooCodeInc/Roo-Code/issues/6112 by @sebinseban, PR by @NaccOll)
    feat: auto-refresh marketplace data when organization settings change (thanks @app/roomote!)
    fix: kill button for execute_command tool (thanks @daniel-lxs!)

[Release v3.25.3](https://github.com/RooCodeInc/Roo-Code/releases/tag/v3.25.3)
[3.25.3] - 2025-07-30

    Allow queueing messages with images
    Increase Claude Code default max output tokens to 16k (https://github.com/RooCodeInc/Roo-Code/issues/6125 by @bpeterson1991, PR by @app/roomote)
    Add docs link for slash commands
    Hide Gemini checkboxes on the welcome view
    Clarify apply_diff tool descriptions to emphasize surgical edits
    Fix: Prevent input clearing when clicking chat buttons (thanks @hassoncs!)
    Update PR reviewer rules and mode configuration (thanks @daniel-lxs!)
    Add translation check action to pull_request.opened event (thanks @app/roomote!)
    Remove "(prev Roo Cline)" from extension title in all languages (thanks @app/roomote!)
    Remove event types mention from PR reviewer rules (thanks @daniel-lxs!)

[Release v3.25.2](https://github.com/RooCodeInc/Roo-Code/releases/tag/v3.25.2)
[3.25.2] - 2025-07-29

    Fix: Show diff view before approval when background edits are disabled (thanks @daniel-lxs!)
    Add support for organization-level MCP controls
    Fix zap icon hover state

[Release v3.25.1](https://github.com/RooCodeInc/Roo-Code/releases/tag/v3.25.1)
[3.25.1] - 2025-07-29

    Add support for GLM-4.5-Air model to Chutes AI provider (https://github.com/RooCodeInc/Roo-Code/issues/6376 by @matbgn, PR by @app/roomote)
    Improve subshell validation for commands

[Release v3.25.0](https://github.com/RooCodeInc/Roo-Code/releases/tag/v3.25.0)
[3.25.0] - 2025-07-29

    Add message queueing (thanks @app/roomote!)
    Add custom slash commands
    Add options for URL Context and Grounding with Google Search to the Gemini provider (thanks @HahaBill!)
    Add image support to read_file tool (thanks @samhvw8!)
    Add experimental setting to prevent editor focus disruption (https://github.com/RooCodeInc/Roo-Code/issues/4784 by @hannesrudolph, PR by @app/roomote)
    Add prompt caching support for LiteLLM (https://github.com/RooCodeInc/Roo-Code/issues/5791 by @steve-gore-snapdocs, PR by @MuriloFP)
    Add markdown table rendering support
    Fix list_files recursive mode now works for dot directories (https://github.com/RooCodeInc/Roo-Code/issues/2992 by @avtc, https://github.com/RooCodeInc/Roo-Code/issues/4807 by @zhang157686, https://github.com/RooCodeInc/Roo-Code/issues/5409 by @MuriloFP, PR by @MuriloFP)
    Add search functionality to mode selector popup and reorganize layout
    Sync API config selector style with mode selector
    Fix keyboard shortcuts for non-QWERTY layouts (https://github.com/RooCodeInc/Roo-Code/issues/6161 by @shlgug, PR by @app/roomote)
    Add ESC key handling for modes, API provider, and indexing settings popovers (thanks @app/roomote!)
    Make task mode sticky to task (thanks @app/roomote!)
    Add text wrapping to command patterns in Manage Command Permissions (thanks @app/roomote!)
    Update list-files test for fixed hidden files bug (thanks @daniel-lxs!)
    Fix normalize Windows paths to forward slashes in mode export (https://github.com/RooCodeInc/Roo-Code/issues/6307 by @hannesrudolph, PR by @app/roomote)
    Ensure form-data >= 4.0.4
    Fix filter out non-text tab inputs (https://github.com/Kilo-Org/kilocode/issues/712 by @szermatt, PR by @hassoncs)

[Release v3.24.0](https://github.com/RooCodeInc/Roo-Code/releases/tag/v3.24.0)
[3.24.0] - 2025-07-25

    Add Hugging Face provider with support for open source models (thanks @TGlide!)
    Add terminal command permissions UI to chat interface
    Add support for Agent Rules standard via AGENTS.md (thanks @sgryphon!)
    Add settings to control diagnostic messages
    Fix auto-approve checkbox to be toggled at any time (thanks @KJ7LNW!)
    Add efficiency warning for single SEARCH/REPLACE blocks in apply_diff (thanks @KJ7LNW!)
    Fix respect maxReadFileLine setting for file mentions to prevent context exhaustion (thanks @sebinseban!)
    Fix Ollama API URL normalization by removing trailing slashes (thanks @Naam!)
    Fix restore list styles for markdown lists in chat interface (thanks @village-way!)
    Add support for bedrock api keys
    Add confirmation dialog and proper cleanup for marketplace mode removal
    Fix cancel auto-approve timer when editing follow-up suggestion (thanks @hassoncs!)
    Fix add error message when no workspace folder is open for code indexing

[Release v3.23.19](https://github.com/RooCodeInc/Roo-Code/releases/tag/v3.23.19)
[3.23.19] - 2025-07-23

    Add Roo Code Cloud Waitlist CTAs (thanks @brunobergher!)
    Split commands on newlines when evaluating auto-approve
    Smarter auto-deny of commands

[Release v3.23.18](https://github.com/RooCodeInc/Roo-Code/releases/tag/v3.23.18)
[3.23.18] - 2025-07-23

    Fix: Resolve 'Bad substitution' error in command parsing (https://github.com/RooCodeInc/Roo-Code/issues/5978 by @KJ7LNW, PR by @daniel-lxs)
    Fix: Add ErrorBoundary component for better error handling (https://github.com/RooCodeInc/Roo-Code/issues/5731 by @elianiva, PR by @KJ7LNW)
    Fix: Todo list toggle not working (thanks @chrarnoldus!)
    Improve: Use SIGKILL for command execution timeouts in the "execa" variant (thanks @cte!)

[Release v3.23.17](https://github.com/RooCodeInc/Roo-Code/releases/tag/v3.23.17)
[3.23.17] - 2025-07-22

    Add: todo list tool enable checkbox to provider advanced settings
    Add: Moonshot provider (thanks @CellenLee!)
    Add: Qwen/Qwen3-235B-A22B-Instruct-2507 model to Chutes AI provider
    Fix: move context condensing prompt to Prompts section (thanks @SannidhyaSah!)
    Add: jump icon for newly created files
    Fix: add character limit to prevent terminal output context explosion
    Fix: resolve global mode export not including rules files
    Fix: enable export, share, and copy buttons during API operations (thanks @MuriloFP!)
    Add: configurable timeout for evals (5-10 min)
    Add: auto-omit MCP content when no servers are configured
    Fix: sort symlinked rules files by symlink names, not target names
    Docs: clarify when to use update_todo_list tool
    Add: Mistral embedding provider (thanks @SannidhyaSah!)
    Fix: add run parameter to vitest command in rules (thanks @KJ7LNW!)
    Update: the max_tokens fallback logic in the sliding window
    Fix: Bedrock and Vertext token counting improvements (thanks @daniel-lxs!)
    Add: llama-4-maverick model to Vertex AI provider (thanks @MuriloFP!)
    Fix: properly distinguish between user cancellations and API failures
    Fix: add case sensitivity mention to suggested fixes in apply_diff error message


## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/429950
base-commit: 7f00165e7bd84169f210466cf4cf387a5f71e2aa
