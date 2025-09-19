From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/miniflux: add apparmor paths for new go runtime
Date: Fri, 19 Sep 2025 20:12:58 +0000
Message-ID: <444413.c3313683779@nixpkgs.nixlore.dev>
In-Reply-To: <444413@nixpkgs.nixlore.dev>
References: <444413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444413#issuecomment-3313683779
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks useful. You may want to also mention this upstream [here](https://gitlab.com/apparmor/apparmor) to keep the abstractions in sync since the GOMAXPROCS change affects other distros that use AppArmor.
