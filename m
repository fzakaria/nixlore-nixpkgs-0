From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] gitlab-runner: 19.5.3 -> 19.6.2
Date: Mon, 07 Dec 2026 10:48:33 +0000
Message-ID: <598665.c7479617763@nixpkgs.nixlore.dev>
In-Reply-To: <598665@nixpkgs.nixlore.dev>
References: <598665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598665#issuecomment-7479617763
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build with

```
> Building subPackage .
> go: go.mod requires go >= 1.26.11 (running go 1.26.10; GOTOOLCHAIN=local)
```
