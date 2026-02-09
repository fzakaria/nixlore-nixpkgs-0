From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.pyrate-limiter_2: init at 2.10.0
Date: Mon, 09 Feb 2026 10:04:02 +0000
Message-ID: <488243.rc2781722890@nixpkgs.nixlore.dev>
In-Reply-To: <488243.rc2779667582@nixpkgs.nixlore.dev>
References: <488243@nixpkgs.nixlore.dev> <488243.rc2779667582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488243#discussion_r2781722890
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-ratelimiter/default.nix b/pkgs/development/python-modules/requests-ratelimiter/default.nix

> Is it worth unmarking this as broken but pinning it to pyrate-limiter_v2?

@dotlambda is strictly against that, see:

https://discourse.nixos.org/t/several-comments-about-priorities-and-new-policies-in-the-python-ecosystem/51790

> Alternatively it sounds like 0.9 should support pyrate-limiter 4 if we could wait

It will take time until that and the dependent packages will be fully ready, see:

- https://github.com/NixOS/nixpkgs/pull/488256
- https://github.com/NixOS/nixpkgs/pull/488255
