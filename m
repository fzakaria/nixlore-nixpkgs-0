From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] omniroute: init at 3.8.53, add nixos module
Date: Sat, 15 Aug 2026 01:41:47 +0000
Message-ID: <548454.c5299875219@nixpkgs.nixlore.dev>
In-Reply-To: <548454@nixpkgs.nixlore.dev>
References: <548454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548454#issuecomment-5299875219
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased and added the NixOS module.
Upstream sometimes expects true/false, sometimes 1/0 for boolean values. I chose the common boolToString.
I'm running roughly this module locally since about two weeks. The hardening options work fine. I'm happy with the RFC42 approach. Feel free to leave new reviews.
