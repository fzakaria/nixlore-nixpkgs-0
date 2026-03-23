From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-swap: 183 -> 199
Date: Mon, 23 Mar 2026 17:24:09 +0000
Message-ID: <502283.c4112347139@nixpkgs.nixlore.dev>
In-Reply-To: <502283@nixpkgs.nixlore.dev>
References: <502283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502283#issuecomment-4112347139
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds are failing with the sandbox enabled on macOS (in GHA, at least) due to:

```
Error: getaddrinfo ENOTFOUND localhost
    at GetAddrInfoReqWrap.onlookup [as oncomplete] (node:internal/dns/promises:88:17) {
  errno: -3008,
  code: 'ENOTFOUND',
  syscall: 'getaddrinfo',
  hostname: 'localhost'
```

Probably need to punch a hole in the sandbox, but I'm not sure what.
