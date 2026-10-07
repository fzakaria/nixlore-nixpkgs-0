From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxPackages.systemd: init
Date: Wed, 07 Oct 2026 23:12:57 +0000
Message-ID: <569853.c6048737748@nixpkgs.nixlore.dev>
In-Reply-To: <569853@nixpkgs.nixlore.dev>
References: <569853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569853#issuecomment-6048737748
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Re. the branch review-comment: once all dependency have landed, let's rebase onto staging-nixos again. I'd expect to have a low rebuild count then since we don't impose any new rebuilds in here, i.e. the thing should resolve itself by then.

Current staging-nixos still has > 25000 rebuilds? https://github.com/NixOS/nixpkgs/pull/571530
