From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyprland: 0.55.4 -> 0.56.0
Date: Mon, 20 Jul 2026 10:18:27 +0000
Message-ID: <543773.c5021162123@nixpkgs.nixlore.dev>
In-Reply-To: <543773@nixpkgs.nixlore.dev>
References: <543773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543773#issuecomment-5021162123
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This just crashes for me on startup. I don't have the time to debug right now.
> 
> Crashes for me too, it seems to be fixed by using the latest hyprutils from #543143.
> 
> Relevant discussion: [hyprwm/Hyprland#15426](https://github.com/hyprwm/Hyprland/discussions/15426)

Indeed, seems to be working fine with hyprutils 0.14.0. I folded the hyprutils upgrade into this PR.
