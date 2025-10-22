From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: migrate from pkgs/games to pkgs/by-name
Date: Wed, 22 Oct 2025 01:11:25 +0000
Message-ID: <454406.c3430094923@nixpkgs.nixlore.dev>
In-Reply-To: <454406@nixpkgs.nixlore.dev>
References: <454406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454406#issuecomment-3430094923
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454406`
Commit: [`99785df8f985fc6eccf6ee1150efa80982b93e8e`](https://github.com/NixOS/nixpkgs/commit/99785df8f985fc6eccf6ee1150efa80982b93e8e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/99785df8f985fc6eccf6ee1150efa80982b93e8e..pull/454406/head))
Merge: [`d9fb2cc658895b216cf5dd185292826c726530ab`](https://github.com/NixOS/nixpkgs/commit/d9fb2cc658895b216cf5dd185292826c726530ab)

Logs: https://github.com/guylamar2006/nixpkgs-review-gha/actions/runs/18702093826

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- pentobi

  :x: 1 package failed to build:

- chiaki

---

Error logs: `x86_64-linux`

chiaki
<pre>Running phase: qtPreHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qtPreHook&quot; }
Error: wrapQtAppsHook is not used, and dontWrapQtApps is not set.</pre>

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- pentobi

  :x: 1 package failed to build:

- chiaki

---

Error logs: `aarch64-linux`

chiaki
<pre>Running phase: qtPreHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qtPreHook&quot; }
Error: wrapQtAppsHook is not used, and dontWrapQtApps is not set.</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- chiaki

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- chiaki
