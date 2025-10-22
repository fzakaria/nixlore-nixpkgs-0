From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksh93: init at 1.0.10
Date: Wed, 22 Oct 2025 09:42:20 +0000
Message-ID: <453889.c3431400311@nixpkgs.nixlore.dev>
In-Reply-To: <453889@nixpkgs.nixlore.dev>
References: <453889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453889#issuecomment-3431400311
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good, it's even worse on x86_64-linux:

```
# src/cmd/ksh93/Mamfile: 1187-1190: make test.ksh
+ cd /build/source/src/cmd/ksh93/tests
+ ./shtests
./shtests[287]: mkdir: not found
mkdir failed
```
