From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-vpn (darwin): 6.4.0 -> 6.5.0
Date: Sun, 07 Jun 2026 08:54:15 +0000
Message-ID: <528944.c4641997098@nixpkgs.nixlore.dev>
In-Reply-To: <528944@nixpkgs.nixlore.dev>
References: <528944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528944#issuecomment-4641997098
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, for your contribution. 

You should also set `strictDeps = true`. This is because these will be set by default in the future. By setting them now, we essentially “prepare” the packages to prevent mass breakages.
