From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brush: 0.2.20 -> 0.2.21
Date: Sat, 16 Aug 2025 04:17:55 +0000
Message-ID: <434109.r3125637511@nixpkgs.nixlore.dev>
In-Reply-To: <434109@nixpkgs.nixlore.dev>
References: <434109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434109#pullrequestreview-3125637511
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 434109`
Commit: `941d54f9897861331211449f10830a38a418d75a`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- brush

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- brush

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- brush

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- brush

---

NOTE:

On the GitHub Actions macos-15 runner(`aarch64-darwin`), tests built with nixpkgs-review succeed(completed) only when the sandbox mode is disabled.
With the sandbox enabled, `nixpkgs-review` doesn't complete, even after waiting for over an hour.
I'm unsure of the reason.
```console
nixpkgs-review pr 434109 --package pkgs.brush.passthru.tests
```

Reviewed-by: kachick <kachick@users.noreply.github.com>
