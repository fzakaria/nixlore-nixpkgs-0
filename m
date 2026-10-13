From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dunamai: skip broken Git v3 tests
Date: Tue, 13 Oct 2026 22:02:36 +0000
Message-ID: <573791.c6156130882@nixpkgs.nixlore.dev>
In-Reply-To: <573791@nixpkgs.nixlore.dev>
References: <573791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573791#issuecomment-6156130882
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As expected, no changes to anything built by default; this should only make a difference if Git is being built with breaking changes.

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · ae589bafe112f43b958705ef3e9ef27fc2ac810a → cb56df85d9a67e6c1e215b56e1dd4e1788ca9ec4

Expand this for a reproducible command.
```sh
npb --base ae589bafe112f43b958705ef3e9ef27fc2ac810a --head e7439b6b14ad3cc35d05608ebca9bce01a25f5f8 --patch e7439b6b14ad3cc35d05608ebca9bce01a25f5f8...cb56df85d9a67e6c1e215b56e1dd4e1788ca9ec4 -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

No changes.
