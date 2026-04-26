From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-networkd: add new options for v260
Date: Sun, 26 Apr 2026 12:25:24 +0000
Message-ID: <513521.c4322017910@nixpkgs.nixlore.dev>
In-Reply-To: <513521@nixpkgs.nixlore.dev>
References: <513521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513521#issuecomment-4322017910
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like your choice for `AllowedAuthenticationMechanisms` is right, https://www.freedesktop.org/software/ModemManager/api/1.0.0/ModemManager-Flags-and-Enumerations.html#MMBearerAllowedAuth mentions these too (don't see how unknown would make sense to set). and `assertValuesSomeOfOr` is for whitespace-separated lists.
