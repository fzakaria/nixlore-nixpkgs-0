From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinact: sync go patch version
Date: Sat, 11 Apr 2026 06:01:18 +0000
Message-ID: <472064.c4228308621@nixpkgs.nixlore.dev>
In-Reply-To: <472064@nixpkgs.nixlore.dev>
References: <472064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472064#issuecomment-4228308621
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still think this approach is better for maintaining this package, but I'll close this PR for now. This PR has had no reviews for five months.
Also, nixpkgs-review skips updates when it finds this PR.

https://nixpkgs-update-logs.nix-community.org/pinact/2026-04-05.log

```
There might already be an open PR for this update:
- pinact: sync go patch version
  URL "https://api.github.com/repos/NixOS/nixpkgs/issues/472064"
```

Additionally, upstream updates have slowed down since version 3.9.0 in February. So it should be okay unless a release rush comes again.
Even if it happens, it will settle into a good balance between upstream and the Go version within a few months.
