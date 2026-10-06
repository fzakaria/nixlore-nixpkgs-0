From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gom: fix cross compilation
Date: Tue, 06 Oct 2026 22:02:37 +0000
Message-ID: <565676.c6026268548@nixpkgs.nixlore.dev>
In-Reply-To: <565676@nixpkgs.nixlore.dev>
References: <565676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565676#issuecomment-6026268548
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

calls fails only on GHA due to bwrap.

## :x: `nixpkgs-review` result for [#565676](https://github.com/NixOS/nixpkgs/pull/565676)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 565676`
Commit: [`457cacba923c72df12216bcc90c8c059e2d6a1f6`](https://github.com/NixOS/nixpkgs/commit/457cacba923c72df12216bcc90c8c059e2d6a1f6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/457cacba923c72df12216bcc90c8c059e2d6a1f6..pull/565676/head))
Merge: [`1f6b9cac82038d2fcf52f3850d270d9ce85cdcc7`](https://github.com/NixOS/nixpkgs/commit/1f6b9cac82038d2fcf52f3850d270d9ce85cdcc7)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/37534999562/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- calls

  :white_check_mark: 11 packages built:

- cheese
- gnome-builder
- gnome-manuals
- gnome-music
- gnome-pomodoro
- gom
- grilo-plugins
- libfoundry
- totem
- vala-language-server
- vscode-extensions.prince781.vala

---
### `aarch64-linux`

  :x: 1 package failed to build:

- calls

  :white_check_mark: 11 packages built:

- cheese
- gnome-builder
- gnome-manuals
- gnome-music
- gnome-pomodoro
- gom
- grilo-plugins
- libfoundry
- totem
- vala-language-server
- vscode-extensions.prince781.vala

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gom
