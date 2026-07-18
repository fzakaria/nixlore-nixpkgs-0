From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rfcat: disable for python >= 3.13
Date: Sat, 18 Jul 2026 14:18:57 +0000
Message-ID: <543171.r4728650606@nixpkgs.nixlore.dev>
In-Reply-To: <543171@nixpkgs.nixlore.dev>
References: <543171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543171#pullrequestreview-4728650606
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The correct way to do this would be `disabled = pythonAtLeast "3.13" ` but I'm also okay with dropping the package.
