From: "AntonLydike" <AntonLydike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plausible: Missing release/COOKIE crashes plausible cli
Date: Mon, 11 Aug 2025 13:51:33 +0000
Message-ID: <432747.c3174945977@nixpkgs.nixlore.dev>
In-Reply-To: <432747@nixpkgs.nixlore.dev>
References: <432747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432747#issuecomment-3174945977
X-GitHub-Login: AntonLydike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is in fact not broken, instead the `plausible` command expects the `RELEASE_COOKIE` environment variable to be set...
