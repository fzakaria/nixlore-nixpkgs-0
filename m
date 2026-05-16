From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediathekview: 14.4.2 -> 14.5.0
Date: Sat, 16 May 2026 22:25:58 +0000
Message-ID: <501931.r4304443857@nixpkgs.nixlore.dev>
In-Reply-To: <501931@nixpkgs.nixlore.dev>
References: <501931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501931#pullrequestreview-4304443857
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Fails to build on `darwin-aarch64`. It looks like this package (at least as is currently written) is Linux-only. It should probably be marked as:

```
platforms = lib.platforms.linux;
```

See:

 *  PR #521125
