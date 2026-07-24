From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-codegen: init at 1.0
Date: Fri, 24 Jul 2026 00:00:53 +0000
Message-ID: <541373.c5064717553@nixpkgs.nixlore.dev>
In-Reply-To: <541373@nixpkgs.nixlore.dev>
References: <541373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541373#issuecomment-5064717553
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What version of Python are you building this with?  When I try to build `python3Packages.python-codegen`, I get:
```
importlib.metadata.PackageNotFoundError: No package metadata was found for python-codegen
```
I suspect this is because the code in question is exceedingly (over a decade) old.
