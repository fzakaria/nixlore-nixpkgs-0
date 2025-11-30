From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.certifi: 2025.07.14 -> 2025.11.12
Date: Sun, 30 Nov 2025 06:49:23 +0000
Message-ID: <466085.c3592284559@nixpkgs.nixlore.dev>
In-Reply-To: <466085@nixpkgs.nixlore.dev>
References: <466085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466085#issuecomment-3592284559
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the reason for (or having in the first place) the `pythonOlder`?

If you tried to build `python36Packages.certifi` it would fail with
```
error: certifi-2025.11.12 not supported for interpreter python3.6
```
if we actually had `python36` in Nixpkgs. But since certifi supports every version of Python in Nixpkgs, there is no need for `disabled`.
