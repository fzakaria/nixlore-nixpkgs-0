From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: mark linux as broken
Date: Sun, 01 Feb 2026 16:46:00 +0000
Message-ID: <484305.c3831373199@nixpkgs.nixlore.dev>
In-Reply-To: <484305@nixpkgs.nixlore.dev>
References: <484305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484305#issuecomment-3831373199
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Looks like we have a Darwin fix.
> 
> 
> 
> Only on aarch64, still seems to be broken on x86_64.
> 
> 
> 
> https://hydra.nixos.org/job/nixpkgs/unstable/swiftPackages.swift-unwrapped.x86_64-darwin

At a first glance this seems like a transient issue; the only problem I see in the logs is CMake complaining about "No space left on device".
