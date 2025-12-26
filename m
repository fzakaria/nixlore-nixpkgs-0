From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation: avoid build failure with large activation script
Date: Fri, 26 Dec 2025 16:34:22 +0000
Message-ID: <474379.c3693086177@nixpkgs.nixlore.dev>
In-Reply-To: <474379@nixpkgs.nixlore.dev>
References: <474379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474379#issuecomment-3693086177
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gaelj could you give this a try to fix your issue with age-nix? It should be a less invasive solution than https://github.com/NixOS/nixpkgs/pull/433509 without the risk of subtle issues due to subshells.
