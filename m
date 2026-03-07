From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] equibop: use electron 40
Date: Sat, 07 Mar 2026 05:49:01 +0000
Message-ID: <497140.c4015661342@nixpkgs.nixlore.dev>
In-Reply-To: <497140@nixpkgs.nixlore.dev>
References: <497140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497140#issuecomment-4015661342
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't think it is worthwhile to pin electron to fix an issue for one specific compositor. I suggest overriding the drv locally in your nixos configuration.
