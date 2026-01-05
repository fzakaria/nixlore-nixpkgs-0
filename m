From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/{shoko,shoko-webui}: fix to only use stable versions; nixos/shoko: fix linkFarm
Date: Mon, 05 Jan 2026 23:19:47 +0000
Message-ID: <476922.c3712440744@nixpkgs.nixlore.dev>
In-Reply-To: <476922@nixpkgs.nixlore.dev>
References: <476922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476922#issuecomment-3712440744
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `buildDotnetModule` always installs the built program to `$out/lib/$pname`. See the [nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#:~:text=executables%20is%20used%20to%20specify%20which%20executables%20get%20wrapped%20to%20%24out%2Fbin%2C%20relative%20to%20%24out%2Flib%2F%24pname.%20if%20this%20is%20unset%2C%20all%20executables%20generated%20will%20get%20installed.%20if%20you%20do%20not%20want%20to%20install%20any%2C%20set%20this%20to%20%5B%5D.%20this%20gets%20done%20in%20the%20prefixup%20phase.)

I will push the change with the move to the `let` statement in a bit.
