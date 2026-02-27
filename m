From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: Add iplvan support
Date: Fri, 27 Feb 2026 07:29:18 +0000
Message-ID: <493244.c3971301742@nixpkgs.nixlore.dev>
In-Reply-To: <493244@nixpkgs.nixlore.dev>
References: <493244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493244#issuecomment-3971301742
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If its the same problem as with docker ipvlans, you need diffrent metrics on the interface and route to access them from the same host via different interface
