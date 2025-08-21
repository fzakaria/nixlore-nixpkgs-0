From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flameshot: 13.0.1 -> 13.1.0
Date: Thu, 21 Aug 2025 15:26:01 +0000
Message-ID: <435558.c3211097070@nixpkgs.nixlore.dev>
In-Reply-To: <435558@nixpkgs.nixlore.dev>
References: <435558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435558#issuecomment-3211097070
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Works for me on Gnome/Wayland/25.05/x86_64

As a heads-up, I just included suggested changes from #435571, though it shouldn't significantly affect the package's runtime.

Tested on those platforms:
`x86_64-linux`: Wayland (Niri) | NixOS 25.11.20250809.85dbfc7 (Xantusia).
`aarch64-darwin`: macOS Sequoia 15.5 | Nix-darwin 25.11.e04a388

 ## `nixpkgs-review` result for [#435558](https://github.com/NixOS/nixpkgs/pull/435558)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 435558`

Logs: https://github.com/dmkhitaryan/nixpkgs-review-gha/actions/runs/17131283440

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- flameshot

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- flameshot

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- flameshot

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- flameshot
