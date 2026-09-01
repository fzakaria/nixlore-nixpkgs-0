From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: dont stop trying to start
Date: Tue, 01 Sep 2026 16:38:35 +0000
Message-ID: <558477.c5497233969@nixpkgs.nixlore.dev>
In-Reply-To: <558477@nixpkgs.nixlore.dev>
References: <558477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558477#issuecomment-5497233969
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > fail because of absence of disk space.
> 
> In my experience many applications do not handle that well or at all. When my postgres froze up the last time because of this 5+ service crashed and probably 3 did not recover well. So I think a reboot is usually required to get things back into shape.

`/run/current-system/bin/switch-to-configuration test` solves those restarts nicely.
