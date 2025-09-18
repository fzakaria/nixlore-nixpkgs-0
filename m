From: "smpl" <smpl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amnezia-vpn: cant connect to amneziawg protocol
Date: Thu, 18 Sep 2025 20:35:57 +0000
Message-ID: <444094.c3309626561@nixpkgs.nixlore.dev>
In-Reply-To: <444094@nixpkgs.nixlore.dev>
References: <444094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444094#issuecomment-3309626561
X-GitHub-Login: smpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

downgrading package amnezia-vpn to 4.8.9.2 don't help (problem still reproduce)

but downgrading nixos to build at 2025-09-10 (10 september) with amnezia-vpn 4.8.10.0 SOLVE problem

looks like problem in some dependencies updated between  2025-09-10 and 2025-09-18
