From: "yamashitax" <yamashitax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abook: fix Darwin build by setting `CFLAGS=-std=gnu17`
Date: Sun, 26 Apr 2026 04:24:31 +0000
Message-ID: <512942.c4321245719@nixpkgs.nixlore.dev>
In-Reply-To: <512942@nixpkgs.nixlore.dev>
References: <512942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512942#issuecomment-4321245719
X-GitHub-Login: yamashitax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > You can merge this into `master` instead due to the small number of rebuilds. (Also, that iteration of `staging-next` was recently merged into `master`, see [#511329 (comment)](https://github.com/NixOS/nixpkgs/issues/511329#issuecomment-4296582322))
> >
> >
> > Should I switch to master for the other PRs as well?
>
> If the number of rebuilds is small (<500), yes.

What is the go-to method for confirming the number of rebuilds?
