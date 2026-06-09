From: "truh" <truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml-server: 1.2026.5 -> 1.2026.6
Date: Tue, 09 Jun 2026 09:03:00 +0000
Message-ID: <529743.c4658163752@nixpkgs.nixlore.dev>
In-Reply-To: <529743@nixpkgs.nixlore.dev>
References: <529743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529743#issuecomment-4658163752
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is broken, please don't merge without actually checking whether the nixos module works. I assume the previous PR was broken too since it also had the failed nixos test.

I'm on stable so if I don't catch this during the PRs it takes a pretty long time until I catch on to some update breaking stuff.

I know I'm not always the fastest at reviewing those update PRs but I actually deploy the updates on a NixOS system and check wether they work,  which I think it more important than getting the updates merged a few days faster.
