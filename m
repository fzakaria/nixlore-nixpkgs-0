From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curlFull: option --dns-servers: the installed libcurl version does not support this
Date: Wed, 04 Feb 2026 04:24:00 +0000
Message-ID: <451543.c3845168606@nixpkgs.nixlore.dev>
In-Reply-To: <451543@nixpkgs.nixlore.dev>
References: <451543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451543#issuecomment-3845168606
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

c-ares support has been removed again because it was causing issues in Nixpkgs: https://github.com/NixOS/nixpkgs/pull/462692

You can get the option back by using `nix-shell -p "curlFull.override { c-aresSupport = true; }"`
