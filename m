From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ncps: 0.8.4 -> 0.8.5
Date: Sun, 15 Feb 2026 23:20:54 +0000
Message-ID: <490669.c3905414766@nixpkgs.nixlore.dev>
In-Reply-To: <490669@nixpkgs.nixlore.dev>
References: <490669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490669#issuecomment-3905414766
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahhh 🤦🏼 

```
❯ grep -r "libiconv" .
./testdata/nar7.go:References: 7h6icyvqv6lqd0bcx41c8h3615rjcqb2-libiconv-109.100.2
./testdata/nar8.go:References: 6ib8qg0filxrwsghdpm04f6i7hlvp482-libiconv-109
./pkg/server/server_test.go:References: 7h6icyvqv6lqd0bcx41c8h3615rjcqb2-libiconv-109.100.2
```

https://github.com/kalbasit/ncps/blob/48f060efae8976a154c0a3cba13c55da615bcb90/testdata/nar7.go#L21
