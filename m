From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordvpn: 5.4.1 -> 6.0.1
Date: Fri, 23 Oct 2026 06:48:36 +0000
Message-ID: <577673.r5624874271@nixpkgs.nixlore.dev>
In-Reply-To: <577673@nixpkgs.nixlore.dev>
References: <577673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577673#pullrequestreview-5624874271
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Live-tested on hardware, upgrading an existing 5.4.1 install: settings migrate fine (Technology → Protocol NordLynx), NordLynx and openvpn_udp connect with the unpatched openvpn, GUI and tray work. Since the major-change box is ticked, could you add an rl-2611 entry noting the removed CLI commands and that open-source builds silently turn `obfuscate` into plain OpenVPN (`daemon/migrations.go`)?
