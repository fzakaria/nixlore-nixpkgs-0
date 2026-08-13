From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: remove frontend firewalling option
Date: Thu, 13 Aug 2026 22:05:46 +0000
Message-ID: <550733.c5286939773@nixpkgs.nixlore.dev>
In-Reply-To: <550733@nixpkgs.nixlore.dev>
References: <550733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550733#issuecomment-5286939773
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like the firewall / TCP port is such an important setting, and I'm having a hard time letting it go... what do you think of making a small custom "nixos" HA integration that configures the TCP port declaratively?
