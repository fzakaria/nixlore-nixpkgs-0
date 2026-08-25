From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] essh: 0.2.8 -> 0.3.3
Date: Tue, 25 Aug 2026 13:51:41 +0000
Message-ID: <556379.c5411391120@nixpkgs.nixlore.dev>
In-Reply-To: <556379@nixpkgs.nixlore.dev>
References: <556379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556379#issuecomment-5411391120
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like you might need
```nix
  __darwinAllowLocalNetworking = true;
```
