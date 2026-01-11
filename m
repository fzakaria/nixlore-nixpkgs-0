From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyarrow: disable test that breaks on Darwin
Date: Sun, 11 Jan 2026 03:37:59 +0000
Message-ID: <477944.c3733942851@nixpkgs.nixlore.dev>
In-Reply-To: <477944@nixpkgs.nixlore.dev>
References: <477944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477944#issuecomment-3733942851
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> even with the sandbox off.

It builds on hydra: https://hydra.nixos.org/eval/1821902?filter=pyarrow&compare=1821892&full=#tabs-still-succeed

I'm afraid this introduces unnecessary workload to unstable.
