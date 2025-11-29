From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cosmic-initial-setup (cross compilation)
Date: Sat, 29 Nov 2025 19:01:59 +0000
Message-ID: <465948.c3591871842@nixpkgs.nixlore.dev>
In-Reply-To: <465948@nixpkgs.nixlore.dev>
References: <465948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465948#issuecomment-3591871842
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Aleksanaa, thank you again for the pointers. I can confirm:

on nixos-unstable (2fad6eac6077f03fe109c4d4eb171cf96791faa4)
revert https://github.com/NixOS/nixpkgs/pull/464981
cherry-pick https://github.com/NixOS/nixpkgs/pull/464707

The cosmic DE (cosmic beta 7) builds on aarch64 (native), aarch64 (cross), and x86-64.

Is there any possibility to time the merging of the revert and the other fix into staging?
