From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nim-unwrapped: drop support for pcre
Date: Sun, 25 Oct 2026 17:53:33 +0000
Message-ID: <578899.c6401091002@nixpkgs.nixlore.dev>
In-Reply-To: <578899@nixpkgs.nixlore.dev>
References: <578899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578899#issuecomment-6401091002
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you mark these broken as needed? Something like

```
meta.broken = true; # requires pcre support, but nim only supports pcre v1
```

One commit per package.
