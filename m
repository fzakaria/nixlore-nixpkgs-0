From: "eeedean" <eeedean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqldiagram: init
Date: Thu, 13 Nov 2025 15:11:12 +0000
Message-ID: <461270.c3528268947@nixpkgs.nixlore.dev>
In-Reply-To: <461270@nixpkgs.nixlore.dev>
References: <461270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461270#issuecomment-3528268947
X-GitHub-Login: eeedean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 461270`
Commit: `53fb5d7f134d0836c492238a4de99473ef3d7f28`

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- sqldiagram

Basic function test of the binary on aarch64-darwin was successful, too.

LGTM, I however don't know, if setting version to `"0"` for every iteration is fine, when there is no version defined by the application author. I think, the version itself is not doing much anyway.
