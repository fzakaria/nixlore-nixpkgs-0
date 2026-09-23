From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nautilus-python: 4.1.0 -> 4.2.0
Date: Wed, 23 Sep 2026 16:44:06 +0000
Message-ID: <563131.r5293904324@nixpkgs.nixlore.dev>
In-Reply-To: <563131@nixpkgs.nixlore.dev>
References: <563131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563131#pullrequestreview-5293904324
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Diff LGTM, generally
- Verified that `nautilus-python` builds on `x86_64-linux`
- Verified the issue and that the version bump fixes it on `x86_64-linux`
- With the current nixpkgs packaging, the upstream changes might be problematic for cross (we shouldn't embed the build python), but I currently lack the time to verify that
