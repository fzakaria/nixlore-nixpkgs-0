From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php83: 8.3.31 -> 8.3.32
Date: Sat, 04 Jul 2026 21:19:59 +0000
Message-ID: <538415.c4883839645@nixpkgs.nixlore.dev>
In-Reply-To: <538415@nixpkgs.nixlore.dev>
References: <538415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538415#issuecomment-4883839645
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not surprised that `pcntl` does not work in GHA (required for the 3 failing apcu tests), especially on Darwin. Does it build on a real machine?
