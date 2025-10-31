From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: init qBittorrent exporter
Date: Fri, 31 Oct 2025 08:12:12 +0000
Message-ID: <456684.c3471760563@nixpkgs.nixlore.dev>
In-Reply-To: <456684@nixpkgs.nixlore.dev>
References: <456684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456684#issuecomment-3471760563
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do think that the option configuration from [my module](https://github.com/NixOS/nixpkgs/blob/bb22d556d1186b7a249ad5cb45c80c435827d1a8/nixos/modules/services/monitoring/prometheus/exporters/qbittorrent.nix) is clearer, so I'd suggest at least considering adopting some of it.

Thanks for taking a look! Deciding how many configuration to add as options is always a balancing act. I feel like the current setup is the most minimalist setup possible. As configuration options can be prone to change I'd prefer not to include all available options. Which one do you think are very common and we cannot do without?
