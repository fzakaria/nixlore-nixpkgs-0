From: "leonklingele" <leonklingele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-10-07
Date: Mon, 20 Oct 2025 05:10:21 +0000
Message-ID: <449539.c3420590578@nixpkgs.nixlore.dev>
In-Reply-To: <449539@nixpkgs.nixlore.dev>
References: <449539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449539#issuecomment-3420590578
X-GitHub-Login: leonklingele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some additional context to @06kellyjac's comment regarding bumping to Go 1.25.3 (instead of Go 1.25.2) in here:

```
Hey all,

This release addresses breakage caused by a security patch included in Go 1.25.2
and 1.24.8, which enforced overly restrictive validation on the parsing of X.509
certificates. We've removed those restrictions while maintaining the security
fix that the initial release addressed.

We apologize for any issues this may have caused.

Roland Shoemaker, for the Go Security team
```

https://groups.google.com/g/golang-nuts/c/NqkcrM10lhs/m/AYIpQK3SBQAJ
