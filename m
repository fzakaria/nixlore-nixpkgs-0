From: "svin24" <svin24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epic-games-launcher: init at 0.121.0
Date: Thu, 15 Oct 2026 05:26:35 +0000
Message-ID: <574139.c6185118018@nixpkgs.nixlore.dev>
In-Reply-To: <574139@nixpkgs.nixlore.dev>
References: <574139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574139#issuecomment-6185118018
X-GitHub-Login: svin24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi I don't know if this is standard for nixpkgs reviews but i made a flake yesterday to test it. 

Due to the fact the epic games launcher uses GE-Proton i needed to use steam.buildRuntimeEnv.

https://github.com/svin24/egs-flake/blob/main/pkgs/epic-games-launcher.nix#L23
