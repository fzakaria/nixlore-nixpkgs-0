From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tests.fetchtorrent.{http,magnet}-link-rqbit
Date: Sat, 09 Aug 2025 12:39:28 +0000
Message-ID: <432001.c3170684685@nixpkgs.nixlore.dev>
In-Reply-To: <432001@nixpkgs.nixlore.dev>
References: <432001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432001#issuecomment-3170684685
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the flatten argument, but I don't like the idea of letting it stick around.
It's nice to have an easy fix for these hypothetical users, but should we really have to maintain this misfeature indefinitely?
I'd say add a warning to `flatten = false;` too and remove it in a year or so.
