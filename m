From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mplayer: enable radio
Date: Sat, 29 Nov 2025 00:18:09 +0000
Message-ID: <466102.c3590735321@nixpkgs.nixlore.dev>
In-Reply-To: <466102@nixpkgs.nixlore.dev>
References: <466102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466102#issuecomment-3590735321
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466102`
Commit: [`52e341871df8c2877985e9549af5455744b751df`](https://github.com/NixOS/nixpkgs/commit/52e341871df8c2877985e9549af5455744b751df) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/52e341871df8c2877985e9549af5455744b751df..pull/466102/head))
Merge: [`420be950de20e0d1063da85a473c5f5e81943666`](https://github.com/NixOS/nixpkgs/commit/420be950de20e0d1063da85a473c5f5e81943666)

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/19776092774

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- devede
- devede.dist
- gopro
- haskellPackages.mplayer-spot
- haskellPackages.mplayer-spot.doc
- hollywood
- mplayer
- vcs

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- devede
- devede.dist
- gopro
- hollywood
- mplayer
- vcs

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- devede
- devede.dist

  :white_check_mark: 3 packages built:

- gopro
- mplayer
- vcs

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- devede
- devede.dist
- gopro
- mplayer
- vcs

---

Error logs: `aarch64-darwin`

mplayer
<pre>Checking for struct sockaddr_in6 ... no
Checking for struct sockaddr sa_len ... no
Checking for arpa/inet.h ... no
Checking for inet_pton() ... no
Checking for inet_aton() ... no
Checking for socklen_t ... no
Checking for closesocket() ... no
Checking for networking ... no
Checking for inet6 ... no
Checking for gethostbyname2 ... no
Checking for SCTP ... no
Checking for sys/un.h ... no
Checking for sys/poll.h ... no
Checking for unistd.h ... no
Checking for emmintrin.h (SSE intrinsics) ... no
Checking for inttypes.h (required) ... no
Checking for sys/bitypes.h (inttypes.h predecessor) ...
Error: Cannot find header either inttypes.h or bitypes.h. There is no chance for compilation to succeed.

Check &quot;config.log&quot; if you do not understand why it failed.</pre>
