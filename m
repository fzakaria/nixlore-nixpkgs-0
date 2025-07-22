From: "DaniD3v" <DaniD3v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm-astronaut: Contains components inconsistent with stated license
Date: Tue, 22 Jul 2025 05:52:08 +0000
Message-ID: <426796.c3101168506@nixpkgs.nixlore.dev>
In-Reply-To: <426796@nixpkgs.nixlore.dev>
References: <426796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426796#issuecomment-3101168506
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, they are still included with the theme. IIRC, I saw them in the `/run/current-system/sw/share/sddm/themes/sddm-astronaut-theme/Fonts` folder.

I see I'll remove those.


> Probably, but without the wallpapers, there isn't much of a theme left.

Users could just use fetchUrl / we could write a little helper for that
