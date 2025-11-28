From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonschema-cli: 0.37.1 -> 0.37.2
Date: Fri, 28 Nov 2025 10:57:19 +0000
Message-ID: <465909.r3518483368@nixpkgs.nixlore.dev>
In-Reply-To: <465909@nixpkgs.nixlore.dev>
References: <465909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465909#pullrequestreview-3518483368
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- Upstream repository introduced a new tag format, `cli-*`, in recent releases that seems appropriate for this package.
- Upstream has not released `cli-0.37.2` yet. `0.37.1` is the current latest CLI version.

~I will postpone this version, even for a patch update.~

```console
> git tag -l 'rust-v0.3*'
rust-v0.30.0
rust-v0.31.0
rust-v0.32.0
rust-v0.32.1
rust-v0.33.0
rust-v0.34.0
rust-v0.35.0
rust-v0.36.0
rust-v0.37.0
rust-v0.37.1
rust-v0.37.2

> git tag -l 'cli-v*'
cli-v0.36.0
cli-v0.37.0
cli-v0.37.1
```

~I'll create another PR.~

---

I will close/postpone this PR and prepare a new one for version 0.37.3 or later.

The reasoning is:

This package uses crates.io because the repository does not contain a `Cargo.lock` file. So, only updating `meta.changelog` in a separate PR would be enough to follow the new `cli-*` tags.

But, 0.37.1 is already old. The latest version is 0.37.3, which requires a fresh update anyway.

---

Hmm... crates.io for `jsonschema-cli` has both 0.37.2 and 0.37.3, but repository only having 0.37.1. Using `cli-` tag might not fit for now.
