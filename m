From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dysk: 3.5.0 -> 3.6.0b
Date: Wed, 24 Dec 2025 05:15:42 +0000
Message-ID: <473664.r3609949185@nixpkgs.nixlore.dev>
In-Reply-To: <473664@nixpkgs.nixlore.dev>
References: <473664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473664#pullrequestreview-3609949185
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 473664`
Commit: `6a99fc30330e22eb38d577a253626177ccbc4eab`

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dysk

Although the PR updates the version to 3.6.0, the version command after local compilation still return 3.5.0
```
dysk --version
dysk 3.5.0
```
