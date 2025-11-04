From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opl3bankeditor: fix build with cmake4
Date: Tue, 04 Nov 2025 18:13:05 +0000
Message-ID: <455048.r3418050976@nixpkgs.nixlore.dev>
In-Reply-To: <455048@nixpkgs.nixlore.dev>
References: <455048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455048#pullrequestreview-3418050976
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The better solution is prolly to uncouple `opl3bankeditor` and `opn2bankeditor` from each other into separate packages, and turn each into an unstable package. The most recent release for each of them was 5y ago, and `opl3bankeditor` has a release in master that fixes the CMake version thing.

But these recent CMake 4 fixes are mostly drive-by, and I don't have the energy right now to  implement the above (or submit the change to the upstreams that are still missing it, so more people benefit from this patching effort - winkwink nudgenudge…).

This'll do for now, I guess. :confused:

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 455048`
Commit: `7bede7dd99b04ddfc02e94bf0c495253ae5be21d`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- nixpkgs-manual
- opl3bankeditor
- opn2bankeditor

---

Both launch & work fine.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
