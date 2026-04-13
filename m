From: "Lippiece" <Lippiece@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cataclysm-dda (cdda-experimental-2026-04-10-0513): segfault crash on execution
Date: Mon, 13 Apr 2026 06:19:44 +0000
Message-ID: <509311.c4234255709@nixpkgs.nixlore.dev>
In-Reply-To: <509311@nixpkgs.nixlore.dev>
References: <509311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509311#issuecomment-4234255709
X-GitHub-Login: Lippiece
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this only happens if you have `opengles` as a renderer in the config folder that catapult manages. I'm going to see if this reproduces without the launcher.
