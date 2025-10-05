From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] atuin-desktop: init at 0.1.3
Date: Sun, 05 Oct 2025 17:32:49 +0000
Message-ID: <448901.c3369205167@nixpkgs.nixlore.dev>
In-Reply-To: <448901@nixpkgs.nixlore.dev>
References: <448901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448901#issuecomment-3369205167
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448901`
Commit: [`af7d11de7b951fd15714d8350857c6f413a9d888`](https://github.com/NixOS/nixpkgs/commit/af7d11de7b951fd15714d8350857c6f413a9d888) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/af7d11de7b951fd15714d8350857c6f413a9d888..pull/448901/head))
Merge: [`4ee0f5d9192fa3fbaa373cf7cede6b276257b638`](https://github.com/NixOS/nixpkgs/commit/4ee0f5d9192fa3fbaa373cf7cede6b276257b638)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/18261422960

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-448901-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/rpbi3wq6jp9p52dzq48p25v9davzdjp8-atuin-desktop-0.1.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-448901-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/4g5jaan17wlmcw4ppmfichhsmdv079bc-atuin-desktop-0.1.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- atuin-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- atuin-desktop

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- atuin-desktop

---

Error logs: `x86_64-darwin`

atuin-desktop
<pre>thread &#x27;workspaces::manager::tests::test_gitignore_in_subdirectory&#x27; panicked at src/workspaces/manager.rs:1166:9:
Events should be generated for valid runbook

---- workspaces::manager::tests::test_hidden_files_ignored stdout ----

thread &#x27;workspaces::manager::tests::test_hidden_files_ignored&#x27; panicked at src/workspaces/manager.rs:1322:9:
Events should be generated for valid runbook

failures:
    workspaces::manager::tests::test_complex_rename
    workspaces::manager::tests::test_debounced_events
    workspaces::manager::tests::test_folder_creation_and_runbook_operations
    workspaces::manager::tests::test_gitignore_in_parent_directory
    workspaces::manager::tests::test_gitignore_in_subdirectory
    workspaces::manager::tests::test_hidden_files_ignored

test result: FAILED. 34 passed; 6 failed; 0 ignored; 0 measured; 0 filtered out; finished in 1.59s

error: test failed, to rerun pass `--bin atuin-desktop`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- atuin-desktop

---

Error logs: `aarch64-darwin`

atuin-desktop
<pre>thread &#x27;workspaces::manager::tests::test_gitignore_in_subdirectory&#x27; panicked at src/workspaces/manager.rs:1166:9:
Events should be generated for valid runbook

---- workspaces::manager::tests::test_hidden_files_ignored stdout ----

thread &#x27;workspaces::manager::tests::test_hidden_files_ignored&#x27; panicked at src/workspaces/manager.rs:1322:9:
Events should be generated for valid runbook

failures:
    workspaces::manager::tests::test_complex_rename
    workspaces::manager::tests::test_debounced_events
    workspaces::manager::tests::test_folder_creation_and_runbook_operations
    workspaces::manager::tests::test_gitignore_in_parent_directory
    workspaces::manager::tests::test_gitignore_in_subdirectory
    workspaces::manager::tests::test_hidden_files_ignored

test result: FAILED. 34 passed; 6 failed; 0 ignored; 0 measured; 0 filtered out; finished in 1.59s

error: test failed, to rerun pass `--bin atuin-desktop`</pre>
