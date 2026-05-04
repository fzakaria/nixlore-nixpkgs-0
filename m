From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fulcrum: 1.12.0.1 -> 2.1.0
Date: Mon, 04 May 2026 14:53:05 +0000
Message-ID: <516032.c4372047900@nixpkgs.nixlore.dev>
In-Reply-To: <516032@nixpkgs.nixlore.dev>
References: <516032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516032#issuecomment-4372047900
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If run against an existing v1.x database without the `--db-upgrade` flag it refuses to start; the upgrade takes around an hour on Bitcoin mainnet

Let's add this to release notes too - let's add the following line to `nixos/doc/manual/release-notes/rl-2605.section.md`:

```
- `fulcrum` has been updated to 2.x. If run against an existing v1.x database without the `--db-upgrade` flag it refuses to start; the upgrade takes around an hour on Bitcoin mainnet.
```
