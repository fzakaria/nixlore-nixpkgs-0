From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naps2: 7.5.3 -> 8.2.1
Date: Tue, 09 Sep 2025 12:53:52 +0000
Message-ID: <434597.c3270612684@nixpkgs.nixlore.dev>
In-Reply-To: <434597@nixpkgs.nixlore.dev>
References: <434597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434597#issuecomment-3270612684
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Out of personal interest, how did you generate the deps.json? Since that is what was apparently holding my humble attempt at upgrading the package back. I was using nuget-to-json, as suggested somewhere in some documentation.
> 
> @Elias-Graf To generate the deps.json I ran `nix-build -A naps2.fetch-deps`. This produced a single file in `$out`, which I copied to the working directory as `deps.nix`. I then executed `deps.nix`. This outputs the `deps.json` file that I used.

You can actually just run `` `nix-build --no-out-link -A naps2.fetch-deps` `` (note the backticks around the command, nix-build will output the path to a script that you can just execute - no need to move it)
