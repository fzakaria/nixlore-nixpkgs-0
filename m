From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wlx-overlay-s: openvr backend doesn't work
Date: Sun, 14 Sep 2025 09:46:35 +0000
Message-ID: <441936.c3289401688@nixpkgs.nixlore.dev>
In-Reply-To: <441936@nixpkgs.nixlore.dev>
References: <441936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441936#issuecomment-3289401688
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might need to run it with `steam-run`, as SteamVR's vrclient.so is dynamically linked and won't work by default on NixOS
