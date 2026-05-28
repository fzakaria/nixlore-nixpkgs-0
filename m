From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] zellijPlugins: add more plugins
Date: Thu, 28 May 2026 07:20:32 +0000
Message-ID: <524984.c4561659048@nixpkgs.nixlore.dev>
In-Reply-To: <524984@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984#issuecomment-4561659048
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uuuh, we have `Cargo.lock`s in here? Well, that I would block.
We need to find another way instead of committing these to nixpkgs, IMHO. If the packages cannot be added without them, I'd rather not have the packages. Upstream should commit their `Cargo.lock` to their repository, that is the way to do it.
