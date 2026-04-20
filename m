From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus: Include TestFsType patch
Date: Mon, 20 Apr 2026 20:24:09 +0000
Message-ID: <511840.c4284044083@nixpkgs.nixlore.dev>
In-Reply-To: <511840@nixpkgs.nixlore.dev>
References: <511840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511840#issuecomment-4284044083
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mentioned a possible solution in the other PR.
```

prometheus-assets> Error: getaddrinfo ENOTFOUND localhost
prometheus-assets>     at GetAddrInfoReqWrap.onlookup [as oncomplete] (node:internal/dns/promises:88:17) {
prometheus-assets>   errno: -3008,
prometheus-assets>   code: 'ENOTFOUND',
prometheus-assets>   syscall: 'getaddrinfo',
prometheus-assets>   hostname: 'localhost'
prometheus-assets> }
```
