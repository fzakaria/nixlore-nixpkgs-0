From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/pki: distrust various roots with compromised intermediates
Date: Tue, 20 Oct 2026 13:01:33 +0000
Message-ID: <576390.c6291452274@nixpkgs.nixlore.dev>
In-Reply-To: <576390@nixpkgs.nixlore.dev>
References: <576390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576390#issuecomment-6291452274
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe `master` directly? Do we want to bundle this with this, for example?
> 
> > [316b009](https://github.com/NixOS/nixpkgs/commit/316b009d0df35ec771286b74cfe94a794b8ee8d0) nixos: Drop scripted stage 1

That was my thought for the cacert rebuild, but for this change it makes no sense.
