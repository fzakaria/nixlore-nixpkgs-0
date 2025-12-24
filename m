From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] cups: 2.4.15 -> 2.4.16
Date: Wed, 24 Dec 2025 00:13:07 +0000
Message-ID: <468820.c3688255677@nixpkgs.nixlore.dev>
In-Reply-To: <468820@nixpkgs.nixlore.dev>
References: <468820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468820#issuecomment-3688255677
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes an insane number of rebuilds, which are aggravated by many nixpkgs tests being so brittle and without a simple way to disable them. Do so many things (e.g. libSDL, QEMU, gitFull: wtf?) really need to depend on CUPS?
