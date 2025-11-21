From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vte: restore lightweight shell integration, build without app; nixos/gdm: generate users
Date: Fri, 21 Nov 2025 15:14:10 +0000
Message-ID: <463526.c3563445930@nixpkgs.nixlore.dev>
In-Reply-To: <463526@nixpkgs.nixlore.dev>
References: <463526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463526#issuecomment-3563445930
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh yeah, I just started to throw that onto every cherry-pick after taking way to many d-tours in openwrt and backporting here, but removed them from the commits.
> 
> Can you please take a look at the actual changes? Are they fine?

The vte changes look good (I also checked the upstream patches), but I stopped at the gdm patch, because it was relatively big, had no justification in the commit message and seemed unrelated to the issue at hand?
