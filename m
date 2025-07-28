From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.latest: nix_2_29 -> nix_2_30
Date: Mon, 28 Jul 2025 13:35:22 +0000
Message-ID: <429084.c3127279015@nixpkgs.nixlore.dev>
In-Reply-To: <429084@nixpkgs.nixlore.dev>
References: <429084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429084#issuecomment-3127279015
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 429084`
Commit: `884794e7769cbcc56531c7abbccc3b15a7aad9d3`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- nixVersions.latest
- nixVersions.latest.dev
- nixVersions.latest.doc
- nixVersions.latest.man

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nixVersions.latest

  :white_check_mark: 3 packages built:

- nixVersions.latest.dev
- nixVersions.latest.doc
- nixVersions.latest.man

---
### `x86_64-darwin`

  :white_check_mark: 4 packages built:

- nixVersions.latest
- nixVersions.latest.dev
- nixVersions.latest.doc
- nixVersions.latest.man

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- nixVersions.latest
- nixVersions.latest.dev
- nixVersions.latest.doc
- nixVersions.latest.man

---

Error logs: `aarch64-linux`

nixVersions.latest
<pre>propagated-build-inputs: File exists
/nix/store/mn88qndi0wz687y97mwn0nwal1hrrw99-nix-store-c-2.30.2-dev/lib:
/nix/store/mn88qndi0wz687y97mwn0nwal1hrrw99-nix-store-c-2.30.2-dev/lib/pkgconfig:
/nix/store/mn88qndi0wz687y97mwn0nwal1hrrw99-nix-store-c-2.30.2-dev/nix-support:
propagated-build-inputs: File exists
/nix/store/mn88qndi0wz687y97mwn0nwal1hrrw99-nix-store-c-2.30.2-dev/include:
/nix/store/gq2ycd91pic6zg7xa5j6yxa71ldnh2ia-nix-util-2.30.2-dev/include:
/nix/store/gq2ycd91pic6zg7xa5j6yxa71ldnh2ia-nix-util-2.30.2-dev/include/nix:
/nix/store/gq2ycd91pic6zg7xa5j6yxa71ldnh2ia-nix-util-2.30.2-dev/include/nix/util:
/nix/store/gq2ycd91pic6zg7xa5j6yxa71ldnh2ia-nix-util-2.30.2-dev/include/nix/util/signature:
/nix/store/gq2ycd91pic6zg7xa5j6yxa71ldnh2ia-nix-util-2.30.2-dev/include/nix/util/args:
/nix/store/gq2ycd91pic6zg7xa5j6yxa71ldnh2ia-nix-util-2.30.2-dev/nix-support:
propagated-build-inputs: File exists
/nix/store/gq2ycd91pic6zg7xa5j6yxa71ldnh2ia-nix-util-2.30.2-dev/lib:
/nix/store/gq2ycd91pic6zg7xa5j6yxa71ldnh2ia-nix-util-2.30.2-dev/lib/pkgconfig:
/nix/store/gygy8qhy8xml16nz4lh0rwqhhjx9a114-nix-util-c-2.30.2-dev/include:
/nix/store/gygy8qhy8xml16nz4lh0rwqhhjx9a114-nix-util-c-2.30.2-dev/nix-support:
propagated-build-inputs: File exists
/nix/store/gygy8qhy8xml16nz4lh0rwqhhjx9a114-nix-util-c-2.30.2-dev/lib:
/nix/store/gygy8qhy8xml16nz4lh0rwqhhjx9a114-nix-util-c-2.30.2-dev/lib/pkgconfig:</pre>
