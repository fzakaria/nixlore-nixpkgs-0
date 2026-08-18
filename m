From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localsend-cli: init at 1.19.0
Date: Tue, 18 Aug 2026 23:40:47 +0000
Message-ID: <552646.r4967072397@nixpkgs.nixlore.dev>
In-Reply-To: <552646@nixpkgs.nixlore.dev>
References: <552646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552646#pullrequestreview-4967072397
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Setting
```nix
__darwinAllowLocalNetworking = true;
```
might help the failing test.
