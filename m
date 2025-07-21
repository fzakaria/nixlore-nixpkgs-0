From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] odamex: 0.9.5 -> 11.0.0
Date: Mon, 21 Jul 2025 11:51:23 +0000
Message-ID: <426898.r3037747400@nixpkgs.nixlore.dev>
In-Reply-To: <426898@nixpkgs.nixlore.dev>
References: <426898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426898#pullrequestreview-3037747400
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to bump for reviewers. Someone will always get to reviewing a package.

`odamex` and `odasrv` work, but `odalaunch` returns this for me:
```
(odalaunch:38565): GLib-GIO-ERROR **: 06:47:40.157: No GSettings schemas are installed on the system
Trace/breakpoint trap (core dumped)
[ble: exit 133]
```
May want to take the desktop entries snippets from another existing PR: https://github.com/NixOS/nixpkgs/pull/388093

Also looks like Darwin stuff isn't being updated:

## `nixpkgs-review` result for [#426898](https://github.com/NixOS/nixpkgs/pull/426898)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426898`

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/16399893213

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- odamex

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- odamex

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
