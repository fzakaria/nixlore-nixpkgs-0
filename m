From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunvox: 2.1.3 -> 2.1.4, additional desktop entries
Date: Tue, 09 Dec 2025 19:04:42 +0000
Message-ID: <467641.r3559228234@nixpkgs.nixlore.dev>
In-Reply-To: <467641@nixpkgs.nixlore.dev>
References: <467641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467641#pullrequestreview-3559228234
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467641`
Commit: `2cf19918ced06b226e9e76727daf6b81a6a386b8`

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sunvox

---

Launches, LGTM.

32-bit ARM is not handled in `desktopItems`, and likely borked cus the binary subdir was renamed to `linux_arm`. But that's already an issue in the currently-packaged version, so it must've happened awhile ago. I'll fix that some other time...

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
