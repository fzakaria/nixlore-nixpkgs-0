From: "deadbaed" <deadbaed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [26.05] opencloud{,-web}: 7.0.0 -> 7.2.0
Date: Sat, 08 Aug 2026 13:05:12 +0000
Message-ID: <549569.c5226228657@nixpkgs.nixlore.dev>
In-Reply-To: <549569@nixpkgs.nixlore.dev>
References: <549569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549569#issuecomment-5226228657
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed the first commit updating to 7.1.0 uses `pnpmBuildHook` inside `nativeBuildInputs`, but it was not passed as an argument in the nix module, causing the parse and treefmt CIs to fail. My bad, should be good now.
