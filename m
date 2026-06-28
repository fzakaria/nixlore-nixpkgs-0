From: "Nytem" <Nytem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openlinkhub: init
Date: Sun, 28 Jun 2026 15:42:41 +0000
Message-ID: <447973.c4826587702@nixpkgs.nixlore.dev>
In-Reply-To: <447973@nixpkgs.nixlore.dev>
References: <447973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447973#issuecomment-4826587702
X-GitHub-Login: Nytem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mikaeladev Hey, so I do have OpenLinkHub functional on NixOS now. A user in the OpenLinkHub discord with the username `erozneo` was the one who made the setup, it kinda broke when updating from 25.11 to 26.05, but I did fix it myself and it works okay again!

It's not home-manager based though, it is a normal nix package, and no configurations are done in the .nix files, it's all through the normal OpenLinkHub web interface or reloading a config backup. It does also have a little quirk where we have to delete the `src` folder inside of OpenLinkHubs directory before we can update the version... (I haven't looked at the module to try and fix that quirk, I only fixed it not building on 26.05)

If you're at all interested in seeing the module just in case it can help you in any way, you can add me on discord for easier communication and so I can send the files, my username is just  `nytem`. There was some little workarounds I had to do to get it to build on 26.05 due to an update in the `go` packages version.
