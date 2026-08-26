From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/util-linux: add tests
Date: Wed, 26 Aug 2026 04:18:52 +0000
Message-ID: <470137.r5026738538@nixpkgs.nixlore.dev>
In-Reply-To: <470137@nixpkgs.nixlore.dev>
References: <470137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470137#pullrequestreview-5026738538
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing with:

```
machine # [   12.733168] TEST[724]: /nix/store/pq0nirvmcg9adr40q4y09n04hhw30ckc-inputDerivation-util-linux-2.42.2: line 2: declare: BASHOPTS: readonly variable
machine # [   12.741375] TEST[724]: /nix/store/pq0nirvmcg9adr40q4y09n04hhw30ckc-inputDerivation-util-linux-2.42.2: line 16: BASH_VERSINFO: readonly variable
machine # [   12.751302] TEST[724]: /nix/store/pq0nirvmcg9adr40q4y09n04hhw30ckc-inputDerivation-util-linux-2.42.2: line 21: declare: EUID: readonly variable
machine # [   12.758557] TEST[724]: /nix/store/pq0nirvmcg9adr40q4y09n04hhw30ckc-inputDerivation-util-linux-2.42.2: line 43: declare: PPID: readonly variable
machine # [   12.765572] TEST[724]: /nix/store/pq0nirvmcg9adr40q4y09n04hhw30ckc-inputDerivation-util-linux-2.42.2: line 49: declare: SHELLOPTS: readonly variable
machine # [   12.772971] TEST[724]: /nix/store/pq0nirvmcg9adr40q4y09n04hhw30ckc-inputDerivation-util-linux-2.42.2: line 57: declare: UID: readonly variable
```
