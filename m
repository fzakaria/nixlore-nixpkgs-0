From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgdboop: 1.3.2 -> 1.4.2
Date: Tue, 28 Jul 2026 11:59:21 +0000
Message-ID: <546367.c5103848820@nixpkgs.nixlore.dev>
In-Reply-To: <546367@nixpkgs.nixlore.dev>
References: <546367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546367#issuecomment-5103848820
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Install failed for me with this patch 👀

makefile was changed in the new update, i just wrote our own installPhase to skip all of that noise.

It should build now if you want to try
