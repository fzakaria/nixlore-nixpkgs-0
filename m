From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/{shoko,shoko-webui}: fix to only use stable versions; nixos/shoko: fix linkFarm
Date: Mon, 05 Jan 2026 20:05:07 +0000
Message-ID: <476922.c3711914581@nixpkgs.nixlore.dev>
In-Reply-To: <476922@nixpkgs.nixlore.dev>
References: <476922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476922#issuecomment-3711914581
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the ${outPath}/lib/${pname} pattern something buildDotnetModule does for every instance? I just wanna make sure it's flexible enough. Also, if we keep this, it might be nicer if you could move the whole linkFarm thing to the let statement.
