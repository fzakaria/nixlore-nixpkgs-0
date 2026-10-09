From: "KellanStevens" <KellanStevens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unifi-endpoint: init at 1.0.4-20; nixos/unifi-endpoint: init
Date: Fri, 09 Oct 2026 16:07:13 +0000
Message-ID: <566483.c6084619680@nixpkgs.nixlore.dev>
In-Reply-To: <566483@nixpkgs.nixlore.dev>
References: <566483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566483#issuecomment-6084619680
X-GitHub-Login: KellanStevens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Patryk27! Tested with security.apparmor.enable = true;: the app launches and the VPN connects as before. There’s no AppArmor profile for these binaries, so they run unconfined. Addressed both comments in the latest push and resolved the old threads.
