From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: switch buildPythonApplication packages to use finalAttrs
Date: Sat, 07 Feb 2026 09:09:59 +0000
Message-ID: <487735.c3864000475@nixpkgs.nixlore.dev>
In-Reply-To: <487735@nixpkgs.nixlore.dev>
References: <487735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487735#issuecomment-3864000475
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i restored the affected packages
no package is using `finalAttrs.dependencies`
```fish
$ rg 'finalAttrs.*dependencies' (git show HEAD | rg -F '+++ b/' | cut -d / -f 2-)
< no matches >
```
