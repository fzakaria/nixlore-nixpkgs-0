From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] algol68g: 3.13.4 -> 3.14.0
Date: Wed, 18 Nov 2026 16:00:59 +0000
Message-ID: <589832.r5960287754@nixpkgs.nixlore.dev>
In-Reply-To: <589832@nixpkgs.nixlore.dev>
References: <589832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589832#pullrequestreview-5960287754
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built on `aarch64-darwin`, I ran a smoke test:
```
a68g --version
cd "$(mktemp -d)"
echo 'print(("Hello from Algol 68", new line))' > hello.a68
a68g hello.a68
```
✅

Reviewed-by: naderhaj <naderhaj@users.noreply.github.com>
