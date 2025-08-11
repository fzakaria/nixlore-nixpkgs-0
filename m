From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] telegram-desktop: 5.16.4 -> 6.0.2, update forks
Date: Mon, 11 Aug 2025 21:57:59 +0000
Message-ID: <428474.c3177016651@nixpkgs.nixlore.dev>
In-Reply-To: <428474@nixpkgs.nixlore.dev>
References: <428474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428474#issuecomment-3177016651
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, should we backport any of the recent telegram updates? Stable is stuck on 5.13.1 right now, which is from last march. Generally this means loss of parity with web, mobile and newer clients. But I don't know what the update policy is. Generally we just backport security holes and bugs, right?

```
In addition, major package version updates with breaking changes are also acceptable for:

    ✔️ Services that would fail without up-to-date client software, such as spotify, steam, and discord
```

This applies to telegram-desktop, so yes, we can backport new major versions.
