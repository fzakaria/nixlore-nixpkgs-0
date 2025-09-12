From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: Add ability to pass basicAuthPasswordFile
Date: Fri, 12 Sep 2025 03:34:07 +0000
Message-ID: <441886.r3214470432@nixpkgs.nixlore.dev>
In-Reply-To: <441886@nixpkgs.nixlore.dev>
References: <441886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441886#pullrequestreview-3214470432
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, I'm okay with the current state, but it would be better to use `lib.types.path` for `basicAuthPasswordFile` rather than `lib.types.str`.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 441886 --package victoriametrics.passthru.tests`
Commit: `5e9f9d708a7f7b496f43add2de6e54d91aead238`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- victoriametrics.passthru.tests.victoriametrics.external-promscrape-config
- victoriametrics.passthru.tests.victoriametrics.remote-write
- victoriametrics.passthru.tests.victoriametrics.vmalert

Reviewed-by: ryan4yin <ryan4yin@users.noreply.github.com>
