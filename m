From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "llama-cpp: 6981 -> 7062"
Date: Sun, 16 Nov 2025 00:45:43 +0000
Message-ID: <462096.c3537207990@nixpkgs.nixlore.dev>
In-Reply-To: <462096@nixpkgs.nixlore.dev>
References: <462096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462096#issuecomment-3537207990
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol please review and merge ASAP.

Note: The bump wasn't tested for Darwin before merging, nor you gave maintainers of the package an opportunity to test it. This is not the first time this package gets broken for Darwin users by reckless merges.

Please, in the future, try to follow the guidelines in `maintainers/README.md` when merging patches for `llama-cpp`.

```
For most packages, we expect committers to wait at least a week before merging changes not endorsed by a package maintainer (which may be themselves).
This should leave enough time for the maintainers to provide feedback.
```
