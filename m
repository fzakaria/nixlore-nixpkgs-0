From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: patchelf failures caused by 0.19.2
Date: Fri, 30 Oct 2026 18:51:31 +0000
Message-ID: <577387.c6530963526@nixpkgs.nixlore.dev>
In-Reply-To: <577387@nixpkgs.nixlore.dev>
References: <577387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577387#issuecomment-6530963526
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> when will patchelf finally be fixed in upstream and updated in nixpkgs? seems like a very-very slow reaction time for a dependency that's like at the core of nixpkgs and affects many-many packages.

There's some discussion of the patchelf release here: https://github.com/NixOS/patchelf/pull/672#issuecomment-6527514444

I'm sure it'll quickly go into staging after that.  The fact that it's at the core of nixpkgs is why it need to go through staging.
