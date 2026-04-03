From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: fix unit: RequiresMountsFor for stateful directories
Date: Fri, 03 Apr 2026 04:11:51 +0000
Message-ID: <505449.c4181739169@nixpkgs.nixlore.dev>
In-Reply-To: <505449@nixpkgs.nixlore.dev>
References: <505449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505449#issuecomment-4181739169
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is this an obligation of the module? I don't recall seeing similar behaviour in other modules which I would expect also require it to address the issue.

could you show similar behaviour in other modules?
my gut feeling is that this should be the impermanence solutions obligation.
