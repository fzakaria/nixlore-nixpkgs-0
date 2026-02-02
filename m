From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: abort when encountering unknown xorg drivers
Date: Mon, 02 Feb 2026 17:25:37 +0000
Message-ID: <486149.c3836626895@nixpkgs.nixlore.dev>
In-Reply-To: <486149@nixpkgs.nixlore.dev>
References: <486149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486149#issuecomment-3836626895
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind. This was introduced in https://github.com/NixOS/nixpkgs/commit/22088b4b25119083d8adfc055073f563b9cd8115 and the underlying issue is still there.

I'm going to use an assertion instead to check if `services.xserver.drivers` matches `services.xserver.videoDrivers` after the fact to let the nvidia module do its thing.
