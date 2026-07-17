From: "truh" <truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libmamba: 2.4.0 -> 2.6.2
Date: Fri, 17 Jul 2026 08:29:09 +0000
Message-ID: <522767.c5000720750@nixpkgs.nixlore.dev>
In-Reply-To: <522767@nixpkgs.nixlore.dev>
References: <522767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522767#issuecomment-5000720750
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've stopped using mamba entirely. It's the only virtual environment managment tool where I regularly need to read through the sources and .nix files to get it working again.

It really shouldn't be wrapped.
micromamba (in nixpkgs) is in an even weirder state than mamba-cpp. I woulnd't expect the switch to fix things by itself though.
