From: "KingRocco21" <KingRocco21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] COSMIC stable 1.8.0
Date: Mon, 16 Nov 2026 22:52:33 +0000
Message-ID: <562003.c6931800100@nixpkgs.nixlore.dev>
In-Reply-To: <562003@nixpkgs.nixlore.dev>
References: <562003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562003#issuecomment-6931800100
X-GitHub-Login: KingRocco21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Semi-related to the above, should system76-scheduler be also enabled by default? It is what upstream uses and it does have integration with the rest of the cosmic ecosystem

@Yethal
Where did you get this information? system76-scheduler is nowhere to be found in [cosmic-epoch](https://github.com/pop-os/cosmic-epoch#components-of-cosmic-desktop). It was used in the GNOME version of PopOS, but it doesn't work properly with the new Rust version of COSMIC because cosmic-comp doesn't report the foreground process to system76-scheduler.

I ask this because system76-scheduler de-prioritizes some of my interactive applications (like Rnote) and makes them lag.
