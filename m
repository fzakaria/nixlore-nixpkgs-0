From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go: build PIE by default
Date: Wed, 08 Oct 2025 00:18:16 +0000
Message-ID: <442965.c3379123119@nixpkgs.nixlore.dev>
In-Reply-To: <442965@nixpkgs.nixlore.dev>
References: <442965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442965#issuecomment-3379123119
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the right thing to do? Can we push a patch to disable that test?

I think having the enable-default-pie patch not change anything when cross is being done in a not-nixpkgs-stdenv-aware way would solve this more generally, experimenting.
