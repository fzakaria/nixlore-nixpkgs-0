From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/slurm: different PlugStackConfig on different architectures
Date: Wed, 01 Oct 2025 11:32:52 +0000
Message-ID: <447698.c3355901054@nixpkgs.nixlore.dev>
In-Reply-To: <447698@nixpkgs.nixlore.dev>
References: <447698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447698#issuecomment-3355901054
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be able to suppress that check by adding "DebugFlags=NO_CONF_HASH" to your config.
