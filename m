From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Envoy HTTP: OAuth2 filter late async token completion after stream teardown (UAF / crash risk)
Date: Wed, 09 Sep 2026 00:13:08 +0000
Message-ID: <535937.c5593733161@nixpkgs.nixlore.dev>
In-Reply-To: <535937@nixpkgs.nixlore.dev>
References: <535937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535937#issuecomment-5593733161
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is fixed in `envoy-bin` 1.37.5 / 1.38.3 (per branch) and the latest bumps are to 1.39.1 by 6f9e4b915311 on master and 1.37.6 by eba104577bb8 on release-26.05, both in the channels now, so closing this. reopen if i've missed something
