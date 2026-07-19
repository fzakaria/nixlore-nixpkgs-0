From: "dimkauzh" <dimkauzh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rfcat: disable for python >= 3.13
Date: Sun, 19 Jul 2026 18:34:35 +0000
Message-ID: <543171.c5016910736@nixpkgs.nixlore.dev>
In-Reply-To: <543171@nixpkgs.nixlore.dev>
References: <543171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543171#issuecomment-5016910736
X-GitHub-Login: dimkauzh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The correct way to do this would be `disabled = pythonAtLeast "3.13" ` but I'm also okay with dropping the package.

I'll do that in a bit, good catch!
