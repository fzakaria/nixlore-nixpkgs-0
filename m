From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pretix.plugins.oidc: init at 2.3.1
Date: Wed, 17 Dec 2025 15:45:19 +0000
Message-ID: <471698.c3665955990@nixpkgs.nixlore.dev>
In-Reply-To: <471698@nixpkgs.nixlore.dev>
References: <471698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471698#issuecomment-3665955990
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This relies, via oic, on the unmaintained pyjwkest library for JWTs, which is why I ended up not packaging it.

https://github.com/CZ-NIC/pyoidc/issues/649
