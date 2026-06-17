From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.git: 2.35pre20260504 -> 2.35pre20260618
Date: Wed, 17 Jun 2026 17:26:36 +0000
Message-ID: <532575.c4733405212@nixpkgs.nixlore.dev>
In-Reply-To: <532575@nixpkgs.nixlore.dev>
References: <532575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532575#issuecomment-4733405212
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (not very sure) seem to cause repl test failures on linux

Oh no, this is an initialisation ordering issue. Since this is just repl output it doesn't seem like a big issue. Probably the difference is caused by us using unity builds in nix.
