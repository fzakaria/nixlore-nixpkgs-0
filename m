From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/victoriametrics: migrate to container tests
Date: Mon, 22 Jun 2026 01:11:12 +0000
Message-ID: <533105.r4540563956@nixpkgs.nixlore.dev>
In-Reply-To: <533105@nixpkgs.nixlore.dev>
References: <533105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533105#pullrequestreview-4540563956
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with [systemd-nspawn settings](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/development/running-nixos-tests.section.md#test-opt-containers) configured:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 533105 --package victoriametrics.passthru.tests`
Commit: `fa37940bfe22a20ca1c8733858086ac98101a6b7`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- victoriametrics.passthru.tests.external-promscrape-config
- victoriametrics.passthru.tests.remote-write
- victoriametrics.passthru.tests.vmalert

Reviewed-by: ryan4yin <ryan4yin@users.noreply.github.com>
