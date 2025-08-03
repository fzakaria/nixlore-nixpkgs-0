From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mubeng: 0.22.0 -> 0.23.0
Date: Sun, 03 Aug 2025 17:45:52 +0000
Message-ID: <430543.r3082305084@nixpkgs.nixlore.dev>
In-Reply-To: <430543@nixpkgs.nixlore.dev>
References: <430543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430543#pullrequestreview-3082305084
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
> ./bin/mubeng --version
mubeng version unknown (go-get)
```
https://github.com/NixOS/nixpkgs/blob/116215e1a8b1e3ada17bb1c04a1012976f1b55df/pkgs/by-name/mu/mubeng/package.nix#L23

I've found that the version embed isn't working. However, this issue seems unrelated to the current update.
I sent the PR is https://github.com/NixOS/nixpkgs/pull/430703.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 430543`
Commit: `03ea0c764f9087d941dc8cce6e7aaa1caeebdf3e`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mubeng

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mubeng

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- mubeng

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- mubeng

Reviewed-by: kachick <kachick@users.noreply.github.com>
