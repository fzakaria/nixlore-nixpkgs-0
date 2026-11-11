From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rumdl: 0.3.2 -> 0.3.3
Date: Wed, 11 Nov 2026 11:00:18 +0000
Message-ID: <586610.r5857579091@nixpkgs.nixlore.dev>
In-Reply-To: <586610@nixpkgs.nixlore.dev>
References: <586610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586610#pullrequestreview-5857579091
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the update, removing the no longer needed `gitMinimal` dependency (nice catch!), your contributions to [upstream](https://github.com/rvben/rumdl/pull/979), and volunteering as a maintainer.

However, the commit named [cleanup](https://github.com/NixOS/nixpkgs/pull/586610/changes/1e29c7546a34f36487c15a687527431e5ac87865) includes many style changes that are not needed. As long as our formatter does not report errors on the current code, please avoid this kind of change. Styling is mostly a matter of personal preference. It adds noise to reviews and leads to repeated changes whenever contributors with different preferences open PRs.

Could you keep only the essential changes in this PR? If the diff stays minimal, I am happy to approve it. If you open a separate PR for those style changes to make future maintenance easier for you, I will step back and not block it.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586610`
Commit: `29bf1d31a79eaa312c5f44c9728719f3d044585b`

---
### `x86_64-linux`

  ✅ 1 package built:

- rumdl

---
### `aarch64-linux`

  ✅ 1 package built:

- rumdl

---
### `aarch64-darwin` (sandbox=true)

  ✅ 1 package built:

- rumdl

---
### `aarch64-darwin` (sandbox=false)

  ✅ 1 package built:

- rumdl

---

[Built in this run](https://github.com/kachick/nixpkgs-reviewing-workspace/actions/runs/42999718249) (nixpkgs-review 4.0.0)
