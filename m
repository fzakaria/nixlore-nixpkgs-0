From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ghostunnel: Documentation rendering bug
Date: Sun, 10 Aug 2025 16:15:53 +0000
Message-ID: <432550.c3172744216@nixpkgs.nixlore.dev>
In-Reply-To: <432550@nixpkgs.nixlore.dev>
References: <432550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432550#issuecomment-3172744216
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A more proper solution would be to have parallel docs infrastructure for these kinds of modules, or a more general framework for this kind of thing, but in https://github.com/NixOS/nixpkgs/pull/430876 I've opted for a simpler implementation for the purpose of agility as we develop the Modular Service feature before deciding whether to keep it.
Apologies for the disruption here.
