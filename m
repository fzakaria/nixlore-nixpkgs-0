From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cups: 2.4.20 -> 2.4.21
Date: Tue, 08 Dec 2026 22:44:02 +0000
Message-ID: <599600.r6250873285@nixpkgs.nixlore.dev>
In-Reply-To: <599600@nixpkgs.nixlore.dev>
References: <599600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599600#pullrequestreview-6250873285
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add
```nix
meta.changelog = "https://github.com/OpenPrinting/cups/blob/v${finalAttrs.version}/CHANGES.md";
```
