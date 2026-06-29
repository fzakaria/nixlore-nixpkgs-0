From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.distutils: use standard zlib
Date: Mon, 29 Jun 2026 22:45:29 +0000
Message-ID: <536823.c4837909757@nixpkgs.nixlore.dev>
In-Reply-To: <536823@nixpkgs.nixlore.dev>
References: <536823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536823#issuecomment-4837909757
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you happen to know why this is causing so many rebuilds on Linux but so few on Darwin? We should try to get rid of any use of distutils.
