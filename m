From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte: fix build for x86_64-linux
Date: Sun, 24 May 2026 10:47:44 +0000
Message-ID: <522768.c4528200372@nixpkgs.nixlore.dev>
In-Reply-To: <522768@nixpkgs.nixlore.dev>
References: <522768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522768#issuecomment-4528200372
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR is required to make configurations with `environment.enableAllTerminfo = true` work (either x86_64 or aarch64!), so it would be nice to merge it before settling whether we want to drop termite.
> 
> For reference, here's the upstream change that removed `to_integral`: [GNOME/vte@407df0a](https://github.com/GNOME/vte/commit/407df0a3e0dadd4d0a258cbe2b5529953de85130) , so this is a fairly trivial fix.

 #522784 is now merged in master.
