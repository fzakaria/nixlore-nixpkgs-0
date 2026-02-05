From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adminneo: fix adminer devenv service when using adminneo pkg
Date: Thu, 05 Feb 2026 11:52:34 +0000
Message-ID: <486883.c3853149785@nixpkgs.nixlore.dev>
In-Reply-To: <486883@nixpkgs.nixlore.dev>
References: <486883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486883#issuecomment-3853149785
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice, this works perfectly. thx! 🙂 So I'm fine with closing the PR if you want.

Thanks for the feedback, will do.

> Not important, just fyi: I don't have a clue why devenv couldn't build your first suggestion:

Well, that's a helpful error messagen ^^'. But I have to admit that using `symlinkJoin` feels hacky, I just couldn't remember the way via `overrideAttrs` yesterday.
