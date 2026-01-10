From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agdaPackages.lib: drop
Date: Sat, 10 Jan 2026 13:37:01 +0000
Message-ID: <462386.c3732784107@nixpkgs.nixlore.dev>
In-Reply-To: <462386@nixpkgs.nixlore.dev>
References: <462386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462386#issuecomment-3732784107
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps 1 makes sense (I don't know, could you explain why you want to "reduce the locations lib gets exposed in"? Is there a tracking issue for this or something?).

Our lib is currently not fully evaluable in a strict eval mode, making it annoying to find stuff added in `pkgs` compared to what's from `lib`.

> I'm not convinced by 2, however; I'd like to avoid mixing packages and lib functions as much as possible.

I don't really care about this anymore; nixpkgs is already such a hot mess of mixing so many data types that I don't really make an effort to separate them till we have agreed in nixpkgs on how we do that. Can split them back into a separate set if that makes you happy.
​
