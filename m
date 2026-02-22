From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking issue] Removing python2 leftovers
Date: Sun, 22 Feb 2026 00:13:23 +0000
Message-ID: <479927.c3939760281@nixpkgs.nixlore.dev>
In-Reply-To: <479927@nixpkgs.nixlore.dev>
References: <479927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479927#issuecomment-3939760281
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it would be the worst idea to move packages off `resholve.mkDerivation`. They can use `makeWrapper` instead.
