From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minhtml: 0.16.4 -> 0.18.1
Date: Thu, 30 Oct 2025 11:53:59 +0000
Message-ID: <456236.r3399158847@nixpkgs.nixlore.dev>
In-Reply-To: <456236@nixpkgs.nixlore.dev>
References: <456236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456236#pullrequestreview-3399158847
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reducing lockfiles!
Could you remove `pname` in `fetchCrate`? Otherwise, LGTM 👍

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 456236`
Commit: `84cd0cb422c554eb2563d01785689674388c5a18`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- minhtml

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- minhtml
