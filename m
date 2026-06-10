From: "JustinLex" <JustinLex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.mullvad-vpn: Fails to open userspace tunnel when in-tunnel IPv6 is enabled
Date: Wed, 10 Jun 2026 09:20:03 +0000
Message-ID: <525136.c4668549437@nixpkgs.nixlore.dev>
In-Reply-To: <525136@nixpkgs.nixlore.dev>
References: <525136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525136#issuecomment-4668549437
X-GitHub-Login: JustinLex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After investigation, this issue appears to be specific to the userspace wireguard tunnel.
