From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyxxd: 1.3.7 -> 1.3.8
Date: Sun, 01 Feb 2026 22:30:44 +0000
Message-ID: <484800.c3832175032@nixpkgs.nixlore.dev>
In-Reply-To: <484800@nixpkgs.nixlore.dev>
References: <484800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484800#issuecomment-3832175032
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broke `rtkit` build on `staging` as:

```
rtkit> ./xml-introspection.h:1:1: error: expected expression before 'unsigned'
rtkit>     1 | unsigned char stdin[] = {
rtkit>       | ^~~~~~~~
```

Looks like `xxd` now produces slightly different output than it used to.
