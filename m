From: "yushisora" <yushisora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/foot: add option xdg.serverAutostart, don't hardcode package
Date: Wed, 20 May 2026 12:31:00 +0000
Message-ID: <493708.c4498405010@nixpkgs.nixlore.dev>
In-Reply-To: <493708@nixpkgs.nixlore.dev>
References: <493708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493708#issuecomment-4498405010
X-GitHub-Login: yushisora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried and it did restart after nixos-rebuild if config changes. Unfortunately foot doesn't have live reload config so I can only set `restartIfChanged = false` to the service and manually restart the server.
