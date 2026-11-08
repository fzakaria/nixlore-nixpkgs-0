From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sendspin: add top-level alias for the python package
Date: Sun, 08 Nov 2026 14:05:20 +0000
Message-ID: <584951.c6722466089@nixpkgs.nixlore.dev>
In-Reply-To: <584951@nixpkgs.nixlore.dev>
References: <584951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584951#issuecomment-6722466089
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think after `nixfmt` it looks like this:
```nix
{ python3Packages }:
with python3Packages;
toPythonApplication sendspin
```
