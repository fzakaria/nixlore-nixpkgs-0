From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system76-scheduler: sandbox the daemon
Date: Tue, 24 Nov 2026 17:51:11 +0000
Message-ID: <592250.c7139797999@nixpkgs.nixlore.dev>
In-Reply-To: <592250@nixpkgs.nixlore.dev>
References: <592250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592250#issuecomment-7139797999
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi! I am working on improving security of my NixOS machines by upstreaming better defaults in alignment with #592357  sorry about the terse commit message. the code changes felt self explanatory so restating them in the commit felt redundant. since we are only restricting access I relied on lack of a build failure and the nixos tests passing as validation
