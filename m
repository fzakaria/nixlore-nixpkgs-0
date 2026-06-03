From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/boot: system no longer boots with systemd stage 1
Date: Wed, 03 Jun 2026 14:08:18 +0000
Message-ID: <527478.c4613225545@nixpkgs.nixlore.dev>
In-Reply-To: <527478@nixpkgs.nixlore.dev>
References: <527478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527478#issuecomment-4613225545
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Are there any other good solutions for this setup with systemd stage 1, that would maybe avoid the `cryptkey` partition altogether?
> 
> Yes, upstreaming: [#525118 (comment)](https://github.com/NixOS/nixpkgs/pull/525118#issuecomment-4570882980). And using systemd.package to carry such patch locally until it landed.

First of all, this is not an answer to the question and I doubt that you are seriously suggesting recompiling systemd all the time as "good".
