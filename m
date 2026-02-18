From: "last-genius" <last-genius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nyrna: init at v2.26.0
Date: Wed, 18 Feb 2026 16:26:08 +0000
Message-ID: <491786.c3921802316@nixpkgs.nixlore.dev>
In-Reply-To: <491786@nixpkgs.nixlore.dev>
References: <491786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491786#issuecomment-3921802316
X-GitHub-Login: last-genius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The files need to be generated using build_runner before building.

Thank you, this fixed it!

Now I'm hitting issues with one of the dependencies and Clang 21. It's solved on trunk (https://github.com/Merrit/nyrna/pull/249), but the fix hasn't been included in a new version yet. I've asked if v2.26.0 is going to be tagged anytime soon, keeping this as draft in the meantime.
