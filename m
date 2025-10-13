From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tini: add patch for cmake minimum version
Date: Mon, 13 Oct 2025 13:09:11 +0000
Message-ID: <451640.c3397469637@nixpkgs.nixlore.dev>
In-Reply-To: <451640@nixpkgs.nixlore.dev>
References: <451640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451640#issuecomment-3397469637
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't see that there is a `docker-tini` derivation that uses a different revision. The second commit unsets the patches for `docker-tini` so there are no failing packages anymore.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 451640`
Commit: `12828f1fa027d9b09bbec49b3a553263514c9aed`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- tini
