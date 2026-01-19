From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-reader: 0-unstable-2025-12-30 -> 0-unstable-2026-01-16
Date: Mon, 19 Jan 2026 12:47:11 +0000
Message-ID: <481523.c3768171615@nixpkgs.nixlore.dev>
In-Reply-To: <481523@nixpkgs.nixlore.dev>
References: <481523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481523#issuecomment-3768171615
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests pass, meaning the reader's basic function of opening simple PDFs is intact.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481523 --additional-package nixosTests.cosmic-noxwayland --additional-package nixosTests.cosmic-autologin --additional-package nixosTests.cosmic-autologin-noxwayland --additional-package nixosTests.cosmic`
Commit: `056f36281a26d5d94d63dc0d7f0a11ad29168006`

---
### `aarch64-linux`

  :white_check_mark: 4 tests built:

- nixosTests.cosmic
- nixosTests.cosmic-autologin
- nixosTests.cosmic-autologin-noxwayland
- nixosTests.cosmic-noxwayland

  :white_check_mark: 2 packages built:

- cosmic-reader
- nixpkgs-manual

---
### `x86_64-linux`

  :white_check_mark: 4 tests built:

- nixosTests.cosmic
- nixosTests.cosmic-autologin
- nixosTests.cosmic-autologin-noxwayland
- nixosTests.cosmic-noxwayland

  :white_check_mark: 2 packages built:

- cosmic-reader
- nixpkgs-manual
