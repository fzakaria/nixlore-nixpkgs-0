From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] podman-desktop: 1.22.1 -> 1.23.1, update fetcherVersion
Date: Sat, 22 Nov 2025 17:53:33 +0000
Message-ID: <463074.c3566925926@nixpkgs.nixlore.dev>
In-Reply-To: <463074@nixpkgs.nixlore.dev>
References: <463074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463074#issuecomment-3566925926
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The coredump is gone. The dashboard now starts on x86_64-darwin and x86_64-linux (X11).
However, the dashboard does not show up when starting on x86_64-linux (Wayland).

I am unsure if this is related to issue https://github.com/podman-desktop/podman-desktop/issues/14123, since I could launch the dashboard on Wayland with current `1.22.1 + electron_38`.
Should we add a workaround similar to https://github.com/podman-desktop/podman-desktop/pull/14383?
```bash
XDG_SESSION_TYPE=x11 nix run .#podman-desktop
```
https://github.com/user-attachments/assets/ac6cc07c-9d1e-40d8-8f8b-54e3faa5c4f9

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 463074`
Commit: `2a6f565c7a3c0fc614255bb8c036f8f3c264eabd`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- podman-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- podman-desktop

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- podman-desktop

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- podman-desktop
