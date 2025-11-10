From: "jimklimov" <jimklimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nut: configure the user and group nut should be built with
Date: Mon, 10 Nov 2025 20:05:24 +0000
Message-ID: <460445.c3513704634@nixpkgs.nixlore.dev>
In-Reply-To: <460445@nixpkgs.nixlore.dev>
References: <460445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460445#issuecomment-3513704634
X-GitHub-Login: jimklimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if it must be part of this PR or was done elsewhere already, but some packaging code must have an effect of `groupadd nutmon; useradd -g nutmon nutmon`.

There are sample/reference packaging scripts in NUT sources that might be generated from templates per `configure` options to do this, but I am not sure if NixOS packages make use of them.
