From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gassist-text: 0.0.14 -> 0.1.0
Date: Tue, 01 Sep 2026 00:27:58 +0000
Message-ID: <558581.r5072784508@nixpkgs.nixlore.dev>
In-Reply-To: <558581@nixpkgs.nixlore.dev>
References: <558581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558581#pullrequestreview-5072784508
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the logs, I suspect the usual culprit
```nix
  __darwinAllowLocalNetworking = true;
```
