From: "usovalx" <usovalx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/config/users-groups.nix: Fix shellcheck errors when building with systemd.enableStrictShellChecks
Date: Thu, 06 Nov 2025 14:57:32 +0000
Message-ID: <453407.c3497655147@nixpkgs.nixlore.dev>
In-Reply-To: <453407@nixpkgs.nixlore.dev>
References: <453407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453407#issuecomment-3497655147
X-GitHub-Login: usovalx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, nice. As long as it’s fixed, I fine with either one.
I’m wondering re my observation about inconsistency of linger settings.
It’s effectively three-valued now (no linger enabled, and then on/off).
I wonder if it should be actually three-valued - leave as is (null?), enable/disable linger on reboot?
