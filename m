From: "BronzeDeer" <BronzeDeer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcluster: add shell completion files
Date: Sun, 26 Jul 2026 10:01:05 +0000
Message-ID: <501416.c5082998959@nixpkgs.nixlore.dev>
In-Reply-To: <501416@nixpkgs.nixlore.dev>
References: <501416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501416#issuecomment-5082998959
X-GitHub-Login: BronzeDeer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: found what I was missing, reverted the line and posted a nixpkgs-review that includes the tests

Integrated suggested fix for cross-compile and rebased.

I have not yet reverted the change for the tmp home in the test since CI seems to clear properly without it
