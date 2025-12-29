From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/etc-overlay with hardened profile: failed to mount /run/nixos-etc-metadata
Date: Mon, 29 Dec 2025 20:57:31 +0000
Message-ID: <474942.c3697529759@nixpkgs.nixlore.dev>
In-Reply-To: <474942@nixpkgs.nixlore.dev>
References: <474942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474942#issuecomment-3697529759
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I continue to think [dropping the profile](https://discourse.nixos.org/t/proposal-to-deprecate-the-hardened-profile/63081/5) is probably the best way forward for now. It breaks a lot of things and causes support burden, it has some questionable settings that are more likely to lower security on average, and nobody is really looking after it (myself included).
