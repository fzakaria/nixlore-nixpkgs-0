From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] electron{,-bin,-chromedriver}: 41 -> 43
Date: Tue, 28 Jul 2026 10:28:55 +0000
Message-ID: <545971.c5102967421@nixpkgs.nixlore.dev>
In-Reply-To: <545971@nixpkgs.nixlore.dev>
References: <545971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545971#issuecomment-5102967421
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `session-desktop` is already broken on master: https://hydra.nixos.org/build/339137632
- `musicfree-desktop` has beta releases which use EOL `electron` version 40, the current release references `electron` 25 in package.json... https://github.com/maotoumao/MusicFreeDesktop/blob/v0.0.8/package.json#L60
