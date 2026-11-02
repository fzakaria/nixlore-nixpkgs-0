From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uv-build: make patch unconditional
Date: Mon, 02 Nov 2026 23:59:43 +0000
Message-ID: <581119.c6591627855@nixpkgs.nixlore.dev>
In-Reply-To: <581119@nixpkgs.nixlore.dev>
References: <581119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581119#issuecomment-6591627855
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not about rebuilds, moreso that this would change code for builds on platforms that have nothing to do with the platform this change is for.
I know this is nixpkgs, where we can compile up, down and any direction we wish, but that fundamentally sounds wrong.
