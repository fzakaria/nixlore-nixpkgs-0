From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woodpecker: 3.20.1 -> 3.21.0
Date: Sun, 29 Nov 2026 19:22:13 +0000
Message-ID: <595162.c7261224881@nixpkgs.nixlore.dev>
In-Reply-To: <595162@nixpkgs.nixlore.dev>
References: <595162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595162#issuecomment-7261224881
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for some reason `aarch64-darwin` creates a `links` folder inside the npm deps result. it's empty tho.

```
 ~/tmp λ diff -qr darwin/v11 local/v11
Only in darwin/v11: links
 [1] ~/tmp λ ls darwin/v11/
 files   index.db.sql   links
 ~/tmp λ ls local/v11/
 files   index.db.sql
 ~/tmp λ ls darwin/v11/links
 ~/tmp λ
```
