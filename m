From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.9.0 -> 2.10.3
Date: Fri, 08 May 2026 15:37:45 +0000
Message-ID: <508784.c4407698864@nixpkgs.nixlore.dev>
In-Reply-To: <508784@nixpkgs.nixlore.dev>
References: <508784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508784#issuecomment-4407698864
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I download through the browser, I end up with an additional layer of `gzip` around the file. This also happens for the `id_` or `if_` direct links. Looks like a browser bug (firefox), though. Also doesn't explain at least 3 different hashes.
```
❯ file agent.tar.gz 
agent.tar.gz: gzip compressed data, original size modulo 2^32 16549441 <== note the expected download size
❯ file agent.tar 
agent.tar: gzip compressed data, from Unix, original size modulo 2^32 36116480
```
