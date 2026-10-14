From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: run pre/post hooks automatically
Date: Wed, 14 Oct 2026 13:24:50 +0000
Message-ID: <570194.c6169412425@nixpkgs.nixlore.dev>
In-Reply-To: <570194@nixpkgs.nixlore.dev>
References: <570194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570194#issuecomment-6169412425
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume a followup treewide PR will take care of removing redundant `runHook`s

Yes. I am not sure I can clean 100% (in presence of `lib.optionalString` and others), but in majority cases, when phase value is a string literal, I have idea what to do.
