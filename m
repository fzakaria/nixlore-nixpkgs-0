From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gosmee: 0.31.0 -> 0.32.0
Date: Sat, 05 Sep 2026 15:15:03 +0000
Message-ID: <555947.c5552744601@nixpkgs.nixlore.dev>
In-Reply-To: <555947@nixpkgs.nixlore.dev>
References: <555947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555947#issuecomment-5552744601
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  gosmee> --- FAIL: TestGetNewHookURL_Success (0.00s)
  gosmee> panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered, repanicked]
```

Please add `__darwinAllowLocalNetworking = true;`
