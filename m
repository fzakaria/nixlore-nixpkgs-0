From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-spreed-signaling: add aarch64-linux & riscv64-linux
Date: Fri, 09 Oct 2026 11:52:16 +0000
Message-ID: <571712.c6080302804@nixpkgs.nixlore.dev>
In-Reply-To: <571712@nixpkgs.nixlore.dev>
References: <571712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571712#issuecomment-6080302804
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  nextcloud-spreed-signaling> --- FAIL: TestAsyncEvents_NATS (10.00s)
  nextcloud-spreed-signaling> panic: Unable to start NATS Server in Go Routine [recovered, repanicked]
```

Probably need `__darwinAllowLocalNetworking = true;`
