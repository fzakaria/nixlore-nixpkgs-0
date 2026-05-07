From: "domcyrus" <domcyrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rustnet: init
Date: Thu, 07 May 2026 10:14:34 +0000
Message-ID: <517620.c4396217283@nixpkgs.nixlore.dev>
In-Reply-To: <517620@nixpkgs.nixlore.dev>
References: <517620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517620#issuecomment-4396217283
X-GitHub-Login: domcyrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc: @dvaerum follow up to #445289 adding a NixOS module that wraps rustnet with the recommended caps (cap_net_raw,cap_bpf,cap_perfmon+eip) so users can run it without sudo. Happy to add you as module maintainer if you'd like.
