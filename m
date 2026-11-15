From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove versioned wtforms from Python libraries
Date: Sun, 15 Nov 2026 01:06:33 +0000
Message-ID: <588387.r5908341024@nixpkgs.nixlore.dev>
In-Reply-To: <588387@nixpkgs.nixlore.dev>
References: <588387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588387#pullrequestreview-5908341024
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will break builds

I suggest you add
```nix
meta.broken = lib.versionAtLeast wtforms.version "...";
```
