From: "xvzc" <xvzc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoofdpi: 0.12.0 -> 1.1.3
Date: Mon, 15 Dec 2025 13:39:14 +0000
Message-ID: <464748.c3655703860@nixpkgs.nixlore.dev>
In-Reply-To: <464748@nixpkgs.nixlore.dev>
References: <464748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464748#issuecomment-3655703860
X-GitHub-Login: xvzc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, I don't have deep knowledge of the NixOS packaging system, so I defer to your judgment. If you have a better solution or prefer to stick to the standard approach, please feel free to do so. My only request is to ensure that ldflags (main.version and main.build) are correctly set and `libpcap` is included as a dependency for non-linux systems.
