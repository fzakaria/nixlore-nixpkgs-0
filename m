From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing configuration profile option for FRR
Date: Mon, 21 Jul 2025 03:48:11 +0000
Message-ID: <426912.c3095133032@nixpkgs.nixlore.dev>
In-Reply-To: <426912@nixpkgs.nixlore.dev>
References: <426912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426912#issuecomment-3095133032
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `frr_profile` just set [`frr defaults <traditional|datacenter>`](https://docs.frrouting.org/en/latest/basic.html#profiles) in `service.frr.config`. But profiles [does not do much](https://github.com/search?q=repo%3AFRRouting%2Ffrr+FRR_CFG_DEFAULT_&type=code) I would rather see those parameters explicitly set in the config.
