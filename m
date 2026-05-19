From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] python3: 3.13 -> 3.14
Date: Tue, 19 May 2026 17:58:57 +0000
Message-ID: <521373.c4490567748@nixpkgs.nixlore.dev>
In-Reply-To: <521373@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373#issuecomment-4490567748
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ diff -r /tmp/pandas-old /tmp/pandas-new
diff '--color=auto' -r /tmp/pandas-old/pandas/_version.py /tmp/pandas-new/pandas/_version.py
28c28
<     git_refnames = " (tag: v3.0.3, 3.0.x)"
---
>     git_refnames = " (tag: v3.0.3)"
```
