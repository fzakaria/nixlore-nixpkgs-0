From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailcat: init at 0.3.0
Date: Fri, 28 Aug 2026 21:29:54 +0000
Message-ID: <556808.c5457962508@nixpkgs.nixlore.dev>
In-Reply-To: <556808@nixpkgs.nixlore.dev>
References: <556808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556808#issuecomment-5457962508
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like you might need
```nix
  __darwinAllowLocalNetworking = true;
```
