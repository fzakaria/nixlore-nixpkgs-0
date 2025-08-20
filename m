From: "nekohasekai" <nekohasekai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sing-box: 1.11.15 -> 1.12.3, nixos/sing-box: add user and group, nixosTests.sing-box: migrate config
Date: Wed, 20 Aug 2025 04:24:23 +0000
Message-ID: <430835.c3204140330@nixpkgs.nixlore.dev>
In-Reply-To: <430835@nixpkgs.nixlore.dev>
References: <430835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430835#issuecomment-3204140330
X-GitHub-Login: nekohasekai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that most people will not need to use the resolved service and its DNS server, since their purpose is to replace systemd-resolved to accept DNS settings set by other software (e.g. NetworkManager, Tailscale), rather than querying through resolved (although it is implemented in the local DNS server in new 1.13 alpha versions).
