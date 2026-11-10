From: "a4blue" <a4blue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stash: 0.31.1 -> 0.32.0
Date: Tue, 10 Nov 2026 21:31:33 +0000
Message-ID: <583938.c6779797086@nixpkgs.nixlore.dev>
In-Reply-To: <583938@nixpkgs.nixlore.dev>
References: <583938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583938#issuecomment-6779797086
X-GitHub-Login: a4blue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails to build for me. I fixed it locally by using buildGo126Module

Seems to be caused by https://github.com/NixOS/nixpkgs/pull/570062
Nice catch :)

I will fix this in a different PR and afterwards this one should be rebased and hopefully everything works again soon
