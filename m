From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] commitizen: 4.13.9 -> 4.16.4
Date: Thu, 23 Jul 2026 10:49:47 +0000
Message-ID: <544829.r4763329401@nixpkgs.nixlore.dev>
In-Reply-To: <544829@nixpkgs.nixlore.dev>
References: <544829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544829#pullrequestreview-4763329401
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works:

```
nix run github:NixOS/nixpkgs/refs/pull/544829/head#commitizen -- version
4.16.4
```

Before, it was broken: https://github.com/NixOS/nixpkgs/pull/539725#issuecomment-5057348930

Please merge. Thanks!

Reviewed-by: yajo <yajo@users.noreply.github.com>
