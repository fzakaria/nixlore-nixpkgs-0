From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ent-go: fix tests with go 1.27
Date: Tue, 10 Nov 2026 12:45:56 +0000
Message-ID: <585548.c6767686660@nixpkgs.nixlore.dev>
In-Reply-To: <585548@nixpkgs.nixlore.dev>
References: <585548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585548#issuecomment-6767686660
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but it used to work before? https://hydra.nixos.org/job/nixos/unstable/nixpkgs.ent-go.x86_64-linux
> 
> I'm not confident just waving this one as "the build sandbox"

thanks, i looked into it and you are correct. its an incompatibility with go 1.27. I will push a fix for it today.
