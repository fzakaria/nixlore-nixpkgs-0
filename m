From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] OpenRCT2: Allow Overriding Asset Sources
Date: Wed, 03 Jun 2026 11:52:46 +0000
Message-ID: <527361.c4612019727@nixpkgs.nixlore.dev>
In-Reply-To: <527361@nixpkgs.nixlore.dev>
References: <527361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527361#issuecomment-4612019727
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good. Don't worry about any of those things; just been on my mind.

As for this PR, please separate the commits out in [logical units](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions).

```
openrct2: add `strictDeps` and `__structuredAttrs`
openrct2: add `zstd`
openrct2: remove patch
openrct2: refactor assets
```

etc.
