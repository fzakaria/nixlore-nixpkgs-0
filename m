From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plover_5: simplify qt6 overriding
Date: Tue, 20 Oct 2026 14:48:48 +0000
Message-ID: <576241.c6293679188@nixpkgs.nixlore.dev>
In-Reply-To: <576241@nixpkgs.nixlore.dev>
References: <576241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576241#issuecomment-6293679188
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my defense, there's something one can only do with this change:

```nix
plover_5.override (previousDeps: {
  qt6 = previousDeps.qt6.overrideScope (f: p: { });
})
```

But I also acknowledged that such usage is relatively rare.
