From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redlib: Make into modular service
Date: Wed, 31 Dec 2025 13:05:51 +0000
Message-ID: <475372.r3620863694@nixpkgs.nixlore.dev>
In-Reply-To: <475372@nixpkgs.nixlore.dev>
References: <475372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475372#pullrequestreview-3620863694
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

down the line, we might consider if modular services could offer semantic interfaces for our currently NixOS-specific parts, like `openFirewall` here, but given the PR scope here of sample service compat layer, I think this looks good.

Reviewed-by: KiaraGrouwstra <KiaraGrouwstra@users.noreply.github.com>
