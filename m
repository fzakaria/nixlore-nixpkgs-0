From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agdaPackages.lib: drop
Date: Sat, 10 Jan 2026 13:57:26 +0000
Message-ID: <462386.c3732855834@nixpkgs.nixlore.dev>
In-Reply-To: <462386@nixpkgs.nixlore.dev>
References: <462386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462386#issuecomment-3732855834
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really care about this anymore; nixpkgs is already such a hot mess of mixing so many data types

Certainly, but that's no reason to make it worse on purpose. Please revert this change.

> Our lib is currently not fully evaluable in a strict eval mode, making it annoying to find stuff added in `pkgs` compared to what's from `lib`.

I don't understand what this has to do with `agdaPackages.lib` extending `lib` or not. Can you elaborate?
