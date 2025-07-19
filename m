From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sdl3-image
Date: Sat, 19 Jul 2025 05:20:20 +0000
Message-ID: <426562.c3091879335@nixpkgs.nixlore.dev>
In-Reply-To: <426562@nixpkgs.nixlore.dev>
References: <426562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426562#issuecomment-3091879335
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be related to `libavif` getting split into `out` and `dev` outputs in #417080. Fails in 16cfdb239668fff30c933759ee456892903d8fd3 from that PR, but succeeds in its parent 81c9418a8217862052728297e6dd0fb21f1180e3.
