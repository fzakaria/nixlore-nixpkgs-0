From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: forward features into passthru
Date: Fri, 26 Jun 2026 20:42:17 +0000
Message-ID: <535309.c4813281669@nixpkgs.nixlore.dev>
In-Reply-To: <535309@nixpkgs.nixlore.dev>
References: <535309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535309#issuecomment-4813281669
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ninelore sorry about that!

I guess my solution was indeed too simple..

I'll find a better solution.

In the meantime, I guess you can simply do
```
...
linuxManualConfig rec {
    ...
    features.efiBootStub = true;
}
```
