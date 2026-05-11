From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocrs: 0.12.0 -> 0.12.2
Date: Mon, 11 May 2026 00:05:38 +0000
Message-ID: <518781.c4416694710@nixpkgs.nixlore.dev>
In-Reply-To: <518781@nixpkgs.nixlore.dev>
References: <518781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518781#issuecomment-4416694710
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 518781`
Commit: `5d3d86187f5b03edf5edbd65e662cec7f2e63183`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tests.config-nix-unit

  :white_check_mark: 1 package built:

- ocrs

---

Error logs: `aarch64-darwin`

tests.config-nix-unit
<pre>warning: `--gc-roots-dir&#x27; not specified
error: filesystem error: in posix_stat: failed to determine attributes for the specified path: Operation not permitted [&quot;/nix/var/nix/profiles/per-user/root/channels/nixpkgs&quot;]</pre>
