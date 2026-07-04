From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php82: 8.2.31 -> 8.2.32
Date: Sat, 04 Jul 2026 21:19:55 +0000
Message-ID: <538414.c4883839501@nixpkgs.nixlore.dev>
In-Reply-To: <538414@nixpkgs.nixlore.dev>
References: <538414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538414#issuecomment-4883839501
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not surprised that `pcntl` does not work in GHA (required for the 3 failing apcu tests), especially on Darwin. Does it build on a real machine?
