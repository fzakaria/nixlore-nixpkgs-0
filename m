From: "iamppborah" <iamppborah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] herdr-core: 0.1.18 -> 0.1.20, herdr-desktop: 0.1.13 -> 0.1.15
Date: Sat, 14 Nov 2026 19:45:13 +0000
Message-ID: <586601.c6883212122@nixpkgs.nixlore.dev>
In-Reply-To: <586601@nixpkgs.nixlore.dev>
References: <586601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586601#issuecomment-6883212122
X-GitHub-Login: iamppborah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586601`
Commit: `502613d8d70bc0b9b2416f58cc7174a792e8ebaa`

---
### `aarch64-darwin`

  ✅ 2 packages built:

- herdr-core
- herdr-desktop

Built with `sandbox = true`; the two `zigDeps` were fetched beforehand with `--option sandbox false`, as the comment on `zigDeps` in both packages suggests. `hc --version` and `herdr-app --version` report 0.1.20 and 0.1.15.
