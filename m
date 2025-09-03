From: "kressnerd" <kressnerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] vscode-extensions.rooveterinaryinc.roo-cline: 3.25.16 -> 3.26.7
Date: Wed, 03 Sep 2025 14:48:55 +0000
Message-ID: <439879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439879
X-GitHub-Login: kressnerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Roo Code version bump to 3.26.7

Release notes from https://github.com/RooCodeInc/Roo-Code/releases

[Release v3.26.7](https://github.com/RooCodeInc/Roo-Code/releases/tag/v3.26.7) [Latest](https://github.com/RooCodeInc/Roo-Code/releases/latest)
[3.26.7] - 2025-09-05

3.26.7 Release - OpenAI Service Tiers

    Feature: Add OpenAI Responses API service tiers (flex/priority) with UI selector and pricing (thanks @hannesrudolph!)
    Feature: Add DeepInfra as a model provider in Roo Code (https://github.com/RooCodeInc/Roo-Code/issues/7661 by @Thachnh, PR by @Thachnh)
    Feature: Update kimi-k2-0905-preview and kimi-k2-turbo-preview models on the Moonshot provider (thanks @CellenLee!)
    Feature: Add kimi-k2-0905-preview to Groq, Moonshot, and Fireworks (thanks @daniel-lxs and Cline!)
    Fix: Prevent countdown timer from showing in history for answered follow-up questions (https://github.com/RooCodeInc/Roo-Code/issues/7624 by @XuyiK, PR by @daniel-lxs)
    Fix: Moonshot's maximum return token count limited to 1024 issue resolved (https://github.com/RooCodeInc/Roo-Code/issues/6936 by @greyishsong, PR by @wangxiaolong100)
    Fix: Add error transform to cryptic OpenAI SDK errors when API key is invalid (https://github.com/RooCodeInc/Roo-Code/issues/7483 by @A0nameless0man, PR by @app/roomote)
    Fix: Validate MCP tool exists before execution (https://github.com/RooCodeInc/Roo-Code/issues/7631 by @R-omk, PR by @app/roomote)
    Fix: Handle zsh glob qualifiers correctly (thanks @mrubens!)
    Fix: Handle zsh process substitution correctly (thanks @mrubens!)
    Fix: Minor zh-TW Traditional Chinese locale typo fix (thanks @PeterDaveHello!)

[Release v3.26.6](https://github.com/RooCodeInc/Roo-Code/releases/tag/v3.26.6)
[3.26.6] - 2025-09-03

3.26.6 Release - Bug Fixes and Tool Improvements

    Add experimental run_slash_command tool to let the model initiate slash commands (thanks @app/roomote!)
    Fix: use askApproval wrapper in insert_content and search_and_replace tools (https://github.com/RooCodeInc/Roo-Code/issues/7648 by @hannesrudolph, PR by @app/roomote)
    Add Kimi K2 Turbo model configuration to moonshotModels (thanks @wangxiaolong100!)
    Fix: preserve scroll position when switching tabs in settings (thanks @DC-Dancao!)

[Release v3.26.5](https://github.com/RooCodeInc/Roo-Code/releases/tag/v3.26.5)
[3.26.5] - 2025-09-03

    feat: Add support for Qwen3 235B A22B Thinking 2507 model in chutes (thanks @mohammad154!)
    feat: Add auto-approve support for MCP access_resource tool (https://github.com/RooCodeInc/Roo-Code/issues/7565 by @m-ibm, PR by @daniel-lxs)
    feat: Add configurable embedding batch size for code indexing (https://github.com/RooCodeInc/Roo-Code/issues/7356 by @BenLampson, PR by @app/roomote)
    fix: Add cache reporting support for OpenAI-Native provider (thanks @hannesrudolph!)
    feat: Move message queue to the extension host for better performance (thanks @cte!)

[Release v3.26.4](https://github.com/RooCodeInc/Roo-Code/releases/tag/v3.26.4)
[3.26.4] - 2025-09-01

    Optimize memory usage for image handling in webview (thanks @daniel-lxs!)
    Fix: Special tokens should not break task processing (https://github.com/RooCodeInc/Roo-Code/issues/7539 by @pwilkin, PR by @pwilkin)
    Add Ollama API key support for Turbo mode (https://github.com/RooCodeInc/Roo-Code/issues/7147 by @LivioGama, PR by @app/roomote)
    Rename Account tab to Cloud tab for clarity (thanks @app/roomote!)
    Add kangaroo-themed release image generation (thanks @mrubens!)

[Release v3.26.3](https://github.com/RooCodeInc/Roo-Code/releases/tag/v3.26.3)
[3.26.3] - 2025-08-29

    Add optional input image parameter to image generation tool (thanks @roomote!)
    Refactor: Flatten image generation settings structure (thanks @daniel-lxs!)
    Show console logging in vitests when the --no-silent flag is set (thanks @hassoncs!)

[Release v3.26.1](https://github.com/RooCodeInc/Roo-Code/releases/tag/v3.26.1)
[3.26.1] - 2025-08-27

    Add Vercel AI Gateway provider integration (thanks @joshualipman123!)
    Add support for Vercel embeddings (thanks @mrubens!)
    Enable on-disk storage for Qdrant vectors and HNSW index (thanks @daniel-lxs!)
    Show model ID in API configuration dropdown (thanks @daniel-lxs!)
    Update tooltip component to match native VSCode tooltip shadow styling (thanks @roomote!)
    Fix: remove duplicate cache display in task header (thanks @mrubens!)
    Random chat text area cleanup (thanks @cte!)

[Release v3.26.0](https://github.com/RooCodeInc/Roo-Code/releases/tag/v3.26.0)
[3.26.0] - 2025-08-26

    Sonic -> Grok Code Fast
    feat: Add Qwen Code CLI API Support with OAuth Authentication (thanks @evinelias and Cline!)
    feat: Add Deepseek v3.1 to Fireworks AI provider (https://github.com/RooCodeInc/Roo-Code/issues/7374 by @dmarkey, PR by @app/roomote)
    Add a built-in /init slash command (thanks @mrubens and @hannesrudolph!)
    Fix: Make auto approve toggle trigger stay (https://github.com/RooCodeInc/Roo-Code/issues/3909 by @kyle-apex, PR by @elianiva)
    Fix: Preserve user input when selecting follow-up choices (https://github.com/RooCodeInc/Roo-Code/issues/7316 by @teihome, PR by @daniel-lxs)
    Fix: Handle Mistral thinking content as reasoning chunks (https://github.com/RooCodeInc/Roo-Code/issues/6842 by @Biotrioo, PR by @app/roomote)
    Fix: Resolve newTaskRequireTodos setting not working correctly (thanks @hannesrudolph!)
    Fix: Requesty model listing (https://github.com/RooCodeInc/Roo-Code/issues/7377 by @dtrugman, PR by @dtrugman)
    feat: Hide static providers with no models from provider list (thanks @daniel-lxs!)
    Add todos parameter to new_task tool usage in issue-fixer mode (thanks @hannesrudolph!)
    Handle substitution patterns in command validation (thanks @mrubens!)
    Mark code-workspace files as protected (thanks @mrubens!)
    Update list of default allowed commands (thanks @mrubens!)
    Follow symlinks in rooignore checks (thanks @mrubens!)
    Show cache read and write prices for OpenRouter inference providers (thanks @chrarnoldus!)
    chore(deps): Update dependency drizzle-kit to v0.31.4 (thanks @app/renovate!)

[Release v3.25.23](https://github.com/RooCodeInc/Roo-Code/releases/tag/v3.25.23)
[3.25.23] - 2025-08-22

    feat: add custom base URL support for Requesty provider (thanks @requesty-JohnCosta27!)
    feat: add DeepSeek V3.1 model to Chutes AI provider (https://github.com/RooCodeInc/Roo-Code/issues/7294 by @dmarkey, PR by @app/roomote)
    Revert "feat: enable loading Roo modes from multiple files in .roo/modes directory" temporarily to fix a bug with mode installation

[Release v3.25.22](https://github.com/RooCodeInc/Roo-Code/releases/tag/v3.25.22)
[3.25.22] - 2025-08-22

    Add prompt caching support for Kimi K2 on Groq (thanks @daniel-lxs and @benank!)
    Add documentation links for global custom instructions in UI (thanks @app/roomote!)

[Release v3.25.21](https://github.com/RooCodeInc/Roo-Code/releases/tag/v3.25.21)
[3.25.21] - 2025-08-21

    Ensure subtask results are provided to GPT-5 in OpenAI Responses API
    Promote the experimental AssistantMessageParser to the default parser
    Update DeepSeek models context window to 128k (thanks @JuanPerezReal)
    Enable grounding features for Vertex AI (thanks @anguslees)
    Allow orchestrator to pass TODO lists to subtasks
    Improved MDM handling
    Handle nullish token values in ContextCondenseRow to prevent UI crash (thanks @s97712)
    Improved context window error handling for OpenAI and other providers
    Add "installed" filter to Roo Marketplace (thanks @semidark)
    Improve filesystem access checks (thanks @elianiva)
    Support for loading Roo modes from multiple YAML files in the .roo/modes/ directory (thanks @farazoman)
    Add Featherless provider (thanks @DarinVerheijke)

[Release v3.25.20](https://github.com/RooCodeInc/Roo-Code/releases/tag/v3.25.20)
[3.25.20] - 2025-08-19

    Add announcement for Sonic model

[Release v3.25.19](https://github.com/RooCodeInc/Roo-Code/releases/tag/v3.25.19)
[3.25.19] - 2025-08-19

    Fix issue where new users couldn't select the Roo Code Cloud provider (thanks @daniel-lxs!)

[Release v3.25.18](https://github.com/RooCodeInc/Roo-Code/releases/tag/v3.25.18)
[3.25.18] - 2025-08-19

    Add new stealth Sonic model through the Roo Code Cloud provider
    Fix: respect enableReasoningEffort setting when determining reasoning usage (https://github.com/RooCodeInc/Roo-Code/issues/7048 by @ikbencasdoei, PR by @app/roomote)
    Fix: prevent duplicate LM Studio models with case-insensitive deduplication (https://github.com/RooCodeInc/Roo-Code/issues/6954 by @fbuechler, PR by @daniel-lxs)
    Feat: simplify ask_followup_question prompt documentation (thanks @daniel-lxs!)
    Feat: simple read_file tool for single-file-only models (thanks @daniel-lxs!)
    Fix: Add missing zaiApiKey and doubaoApiKey to SECRET_STATE_KEYS (https://github.com/RooCodeInc/Roo-Code/issues/7082 by @app/roomote)
    Feat: Add new models and update configurations for vscode-lm (thanks @NaccOll!)

[Release v3.25.17](https://github.com/RooCodeInc/Roo-Code/releases/tag/v3.25.17)
[3.25.17] - 2025-08-17

    Fix: Resolve terminal reuse logic issues

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/439879
base-commit: f221aaf60f02505a735896d58d9986518c0bf0df
