From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nixpkgs: Unclear semantics for `config.allowUnfreePredicate`
Date: Fri, 25 Sep 2026 09:43:51 +0000
Message-ID: <545644.c5830285834@nixpkgs.nixlore.dev>
In-Reply-To: <545644@nixpkgs.nixlore.dev>
References: <545644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545644#issuecomment-5830285834
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps it's easier to just switch to `allowUnfreePackages` which merges additively and has much better semantics for everyday use I feel?
