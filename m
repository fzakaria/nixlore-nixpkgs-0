From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.desktop_notifications: Add Darwin platforms
Date: Thu, 12 Feb 2026 08:51:39 +0000
Message-ID: <478305.c3889562757@nixpkgs.nixlore.dev>
In-Reply-To: <478305@nixpkgs.nixlore.dev>
References: <478305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478305#issuecomment-3889562757
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this seems indeed caused by the sandbox; as it succeed when I triggered a build without the sandbox:

## `nixpkgs-review` result for [#478305](https://github.com/NixOS/nixpkgs/pull/478305)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 478305`
Commit: [`11f4e50e2dca0329d28441ff8a86f51fe52c1d59`](https://github.com/NixOS/nixpkgs/commit/11f4e50e2dca0329d28441ff8a86f51fe52c1d59) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/11f4e50e2dca0329d28441ff8a86f51fe52c1d59..pull/478305/head))
Merge: [`8dc5b15bbb5b4fca78a5e6b652a0c6f626012463`](https://github.com/NixOS/nixpkgs/commit/8dc5b15bbb5b4fca78a5e6b652a0c6f626012463)

Logs: https://github.com/ilkecan/nixpkgs-review-gha/actions/runs/21925196423

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- nushell-plugin-desktop_notifications (nushellPlugins.desktop_notifications)

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- nushell-plugin-desktop_notifications (nushellPlugins.desktop_notifications)

Sorry for the false positive, I will try to understand the sandbox on darwin in more detail.
