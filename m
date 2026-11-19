From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-26.05] msgpack-c: apply patch for CVE-2026-130065
Date: Thu, 19 Nov 2026 02:30:01 +0000
Message-ID: <590168.c6997848147@nixpkgs.nixlore.dev>
In-Reply-To: <590168@nixpkgs.nixlore.dev>
References: <590168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590168#issuecomment-6997848147
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python31{3,4}Packages.conda failure is due to hash mismatch. Same for crystfel (mismatch in imosflm), fluent-bit is:
```
fluent-bit> Undefined symbols for architecture arm64:
fluent-bit>   "_ZSTD_compress", referenced from:
```
