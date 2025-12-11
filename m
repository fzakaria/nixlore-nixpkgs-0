From: "mkannwischer" <mkannwischer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] update and fix `scipopt-*` packages
Date: Thu, 11 Dec 2025 01:46:58 +0000
Message-ID: <463827.c3639684146@nixpkgs.nixlore.dev>
In-Reply-To: <463827@nixpkgs.nixlore.dev>
References: <463827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463827#issuecomment-3639684146
X-GitHub-Login: mkannwischer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, the `metaio (lp)` of  `scipopt-zimpl` test fails on MacOS:
```
...
Test vinst (lp) OK
Test vinst (tbl) OK
Test sos (lp) OK
Test sos (tbl) OK
Test read (lp) OK
Test read (tbl) OK
Test presol (mps) OK
Test presol (tbl) OK
Test presol (mst) OK
Test presol (ord) OK
Test presol.zpl (hum) OK
Test print.zpl (out) OK
Test minlp.zpl (pip) OK
Test metaio (lp) FAIL
Test metaio (out) OK
Test qubo.zpl (qbo: lp) OK
Test qubo.zpl (qbo: q) OK
Test qubo.zpl (qbo: q0cp) OK
Test qubo (tbl) OK
Test bqp50-1 (qbo2) OK
Test ps5-1 (qbo2) OK
Test bqp50-1 (qbo3) OK
Test ps5-1 (qbo3) OK
...
```

Hydra sees the same test failing with the previous version (362): https://hydra.nixos.org/build/314535361
