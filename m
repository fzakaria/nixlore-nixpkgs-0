From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpqxx: 7.10.7 -> 8.0.1
Date: Mon, 08 Jun 2026 04:58:50 +0000
Message-ID: <529281.c4645598465@nixpkgs.nixlore.dev>
In-Reply-To: <529281@nixpkgs.nixlore.dev>
References: <529281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529281#issuecomment-4645598465
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you using this downstream? Because in nixpkgs hydra is the only dependency, so this update (from nixpkgs pov) breaks all reverse dependencies.

Also downstream users may break due to the major release, I'm sure others are using deprecated interfaces. Wonder if we should carry 7 for a bit longer and maybe have them both in nixpkgs for a release or so.
