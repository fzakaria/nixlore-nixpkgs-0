From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/build: re-expose `config` with its helper functions
Date: Sun, 26 Oct 2025 21:49:50 +0000
Message-ID: <455832.c3448949142@nixpkgs.nixlore.dev>
In-Reply-To: <455832@nixpkgs.nixlore.dev>
References: <455832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455832#issuecomment-3448949142
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this broke eval on staging:

> evaluation warning: The 'pie' hardening flag has been removed in favor of enabling PIE by default in compilers and should no longer be used. PIE can be disabled with the -no-pie compiler flag, but this is usually not necessary as most build systems pass this if needed. Usage of the 'pie' hardening flag will become an error in future.

see https://github.com/NixOS/nixpkgs/pull/449771
cc @LunNova
