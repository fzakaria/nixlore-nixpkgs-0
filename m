From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] frigate: 0.17.2 -> 0.18.0
Date: Sun, 20 Sep 2026 21:29:23 +0000
Message-ID: <541441.c5752791814@nixpkgs.nixlore.dev>
In-Reply-To: <541441@nixpkgs.nixlore.dev>
References: <541441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541441#issuecomment-5752791814
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The onetbb fix is already in staging, so I can merge this into master now and have x86_64-linux update, but aarch64-linux broken. Alternatives are sending this via staging, or removing the default models entirely from the package.
