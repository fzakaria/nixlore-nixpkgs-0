From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/modules: add suggestions to invalid option name errors
Date: Tue, 28 Oct 2025 14:32:03 +0000
Message-ID: <442263.c3456809047@nixpkgs.nixlore.dev>
In-Reply-To: <442263@nixpkgs.nixlore.dev>
References: <442263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442263#issuecomment-3456809047
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've applied the performance fix (25ms for the whole `nix-instantiate` on the large test case), as well as a fix for submodules (was tricky with absolute vs relative option paths).
