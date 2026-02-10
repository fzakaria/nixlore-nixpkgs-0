From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unpaper: Depend on a barebone version of ffmpeg to reduce closure size
Date: Tue, 10 Feb 2026 08:34:44 +0000
Message-ID: <488736.c3876147642@nixpkgs.nixlore.dev>
In-Reply-To: <488736@nixpkgs.nixlore.dev>
References: <488736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488736#issuecomment-3876147642
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we would rather want to add bare to here https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/ffmpeg/generic.nix#L396 and only enable the bare minimum to compile it there and then activate the few things we need.

I'll whip up a PR. Depends then on what ffmpeg team is willing to take over
