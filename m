From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homebridge-config-ui-x: 5.6.0 -> 5.8.0
Date: Thu, 30 Oct 2025 14:49:21 +0000
Message-ID: <447236.r3400055860@nixpkgs.nixlore.dev>
In-Reply-To: <447236@nixpkgs.nixlore.dev>
References: <447236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447236#pullrequestreview-3400055860
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

While reviewing this PR, I found that the current `meta.mainProgram` points to a non-existent path.
I submitted a PR to address it here: https://github.com/NixOS/nixpkgs/pull/457005.

However it is not relate to this update, so LGTM.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 447236`
Commit: `4d3878153615a2276f924f455e747b1d4edc8217`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- homebridge-config-ui-x

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- homebridge-config-ui-x

Reviewed-by: kachick <kachick@users.noreply.github.com>
