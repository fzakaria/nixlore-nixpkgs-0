From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: fix webUISupport build
Date: Fri, 03 Jul 2026 14:25:25 +0000
Message-ID: <538020.c4877226040@nixpkgs.nixlore.dev>
In-Reply-To: <538020@nixpkgs.nixlore.dev>
References: <538020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538020#issuecomment-4877226040
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 538020 --extra-nixpkgs-config '{ packageOverrides = pkgs: { tree-sitter-webui = pkgs.tree-sitter.override { webUISupport = true; }; }; }' --package tree-sitter-webui`
Commit: `dedef95861092059b8cd43420ee5caa0c8e2717d`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tree-sitter-webui

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- tree-sitter-webui
