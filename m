From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: deprecate jack.enable
Date: Sun, 15 Nov 2026 14:33:19 +0000
Message-ID: <582717.c6896157689@nixpkgs.nixlore.dev>
In-Reply-To: <582717@nixpkgs.nixlore.dev>
References: <582717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582717#issuecomment-6896157689
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's something you should be doing on the user side, because the package does not know if you're running it in a Pipewire environment or native JACK.
