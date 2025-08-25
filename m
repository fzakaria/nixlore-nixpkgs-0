From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate usages of `nix hash` to `nix-hash`
Date: Mon, 25 Aug 2025 15:42:40 +0000
Message-ID: <436570.c3220784006@nixpkgs.nixlore.dev>
In-Reply-To: <436570@nixpkgs.nixlore.dev>
References: <436570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436570#issuecomment-3220784006
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> GIven that we are only looking at ~10 changes here, this *probably* has been solved differently already.

I've intentionally skipped out on a hundred or so files that still use `nix hash` because I wanted to see what the consensus was before going down the path of implementing them. Quite a lot of them use a mixture of `nix hash convert` (no work on Lix), and `nix hash to-(...)` (works on both).
