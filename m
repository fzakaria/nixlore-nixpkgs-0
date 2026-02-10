From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amp: make deterministic, fix output mismatches
Date: Tue, 10 Feb 2026 01:53:28 +0000
Message-ID: <451738.c3874872229@nixpkgs.nixlore.dev>
In-Reply-To: <451738@nixpkgs.nixlore.dev>
References: <451738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451738#issuecomment-3874872229
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there still an issue? it builds fine for me
```nix
❯ nom-build -A amp
this path will be fetched (2.19 MiB download, 7.32 MiB unpacked):
  /nix/store/yzb6jk174rzrqgknih57vj0hmw14jywx-amp-0.7.1
copying path '/nix/store/yzb6jk174rzrqgknih57vj0hmw14jywx-amp-0.7.1' from 'https://cache.nixos.org'
┏━━━ Downloads       │ Host
┃        │     │     │       localhost
┃        │ ↓ 1 │     │ cache.nixos.org (https)
┗━ ∑ ↓ 0 │ ↓ 1 │ ⏸ 0 │ Finished at 03:52:55 after 5s
/nix/store/yzb6jk174rzrqgknih57vj0hmw14jywx-amp-0.7.1
```
