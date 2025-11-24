From: "dozed-dev" <dozed-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux-rpi armv7l (for Raspberry Pi 2)
Date: Mon, 24 Nov 2025 23:02:08 +0000
Message-ID: <464515.c3573075626@nixpkgs.nixlore.dev>
In-Reply-To: <464515@nixpkgs.nixlore.dev>
References: <464515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464515#issuecomment-3573075626
X-GitHub-Login: dozed-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I investigated a bit, and I'm pretty sure now that the culprit is nix kernel configuration. Setting `enableCommonConfig` to `false` in `linux-rpi.nix` didn't help.
