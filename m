From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Wed, 28 Oct 2026 22:27:27 +0000
Message-ID: <569784.c6482273730@nixpkgs.nixlore.dev>
In-Reply-To: <569784@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#issuecomment-6482273730
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v0.42.0 is out now, but it requires a `filelock` update at least on `master`:

```
filelock>=4.2.1 not satisfied by version 3.32.4
```

This is already in `staging`, but instead of re-targeting, I'd rather just wait for `master` to catch up before I squash the update into this PR. `filelock` is a dependency of Cargo bootstrap, causing a stdenv rebuild.
